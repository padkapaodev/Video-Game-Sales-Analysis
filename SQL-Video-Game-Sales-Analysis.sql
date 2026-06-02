SELECT *
FROM vgsales
LIMIT 10;

--8 queries to answer 8 business questions

--1Market Dominance by Platform: Which gaming platforms have generated the highest global sales, 
--and how many successful titles (e.g., sales > 1M) does each platform have?

SELECT console, SUM(total_sales) AS Revenue_million, COUNT(CASE WHEN total_sales > 1 THEN 1 END) AS Games_count
FROM vgsales
GROUP BY console
ORDER BY Revenue_million DESC;


--2. Regional Market Preferences (NA vs. EU vs. JP): What are the top 3 game genres in North America, Europe, and Japan based on total sales? 
--Are Japanese gaming preferences significantly different from the West?

WITH total_sale AS (
SELECT genre, SUM(na_sales) AS NA_sale ,SUM(pal_sales) AS EU_sale, SUM(jp_sales) AS JP_sale
FROM vgsales
GROUP BY genre
),
ranked_sales AS (
SELECT genre, 'North American' AS Region, RANK() OVER (ORDER BY NA_sale DESC) AS Ranks, NA_sale AS overall_sales FROM total_sale 
UNION ALL 
SELECT genre, 'EUROPE', RANK() OVER (ORDER BY EU_sale DESC), EU_sale FROM total_sale 
UNION ALL 
SELECT genre, 'Japan', RANK() OVER (ORDER BY JP_sale DESC), JP_sale FROM total_sale 
)

SELECT Region, Ranks, genre, overall_sales
FROM ranked_sales
WHERE Ranks <=3;


--3. Publisher Performance and Portfolio Size: Who are the top 10 publishers by total global sales, 
--and what is their average sales per game? (Identify if their success is driven by a few massive blockbusters or a high volume of smaller games).

SELECT publisher, SUM(total_sales) AS Overall_sale, AVG(total_sales) AS Average_sale, COUNT(*) AS Total_games
FROM vgsales
GROUP BY publisher
ORDER BY Overall_sale DESC
LIMIT 10;


--4. Peak Era Analysis & Market Trend Over Time: In which year did the video game industry generate the highest total revenue, 
--and which platform and genre dominated that specific peak year?

SELECT EXTRACT (YEAR FROM release_date::date) AS sales_year, SUM(total_sales) AS total_sale, console, genre
FROM vgsales
WHERE NOT release_date = 'Unknown' 
GROUP BY EXTRACT (YEAR FROM release_date::date), console, genre
ORDER BY total_sale DESC
LIMIT 1;


--5. Platform Longevity and Revenue Trajectory: For long-lasting platforms (like PC, PS2, or X360), 
--what was their sales trajectory over the years? How many years did it take for them to reach their peak sales from launch?

WITH Overall_sale AS (
SELECT console, SUM(total_sales) AS total_revenue, EXTRACT (YEAR FROM release_date::date) AS year_sale
FROM vgsales
WHERE release_date IS NOT NULL AND release_date != 'Unknown'
GROUP BY console, EXTRACT (YEAR FROM release_date::date)
ORDER BY total_revenue DESC
),
Ranked_sale AS (
SELECT 
	console, 
	MIN(year_sale) OVER(PARTITION BY console) AS Launch_year,
	Rank() OVER(PARTITION BY console ORDER BY total_revenue DESC) AS Ranks,
	total_revenue,
	year_sale
FROM Overall_sale
WHERE total_revenue > 0
)
SELECT 
	console AS platform,
	Launch_year,
	year_sale AS Peak_year,
	(year_sale - Launch_year) AS years_to_reach_peak,
	total_revenue AS Peak_revenue
FROM Ranked_sale
WHERE Ranks = 1
ORDER BY Peak_revenue DESC;


--6. The "Other" Market Potential: Which genres or platforms perform exceptionally well in the "Other Sales" region (Rest of the World) 
--compared to the traditional big three (NA, EU, JP)?

SELECT 
	genre, 
	console, 
	ROUND(100 * (SUM(other_sales) / SUM(total_sales))::numeric, 2) AS other_sale_ptg, 
	ROUND(100 * (SUM(na_sales) / SUM(total_sales))::numeric, 2) AS na_sale_ptg,
	ROUND(100 * (SUM(pal_sales) / SUM(total_sales))::numeric, 2) AS pal_sale_ptg,
	ROUND(100 * (SUM(jp_sales) / SUM(total_sales))::numeric, 2) AS jp_sale_ptg
FROM vgsales
WHERE total_sales >0
GROUP BY genre, console
ORDER BY other_sale_ptg DESC;


--7. Genre Saturation vs. Revenue Efficiency: Which genre has the highest number of games released versus the highest average global sales? 
--Is there a genre that is highly saturated but low in return?

SELECT 
    genre, 
    COUNT(*) AS total_games, 
    ROUND(SUM(total_sales)::numeric, 2) AS total_revenue_million,
    ROUND(AVG(total_sales)::numeric, 2) AS avg_sales_per_game 
FROM vgsales
GROUP BY genre
ORDER BY total_games DESC;


--8. Yearly Year-over-Year (YoY) Growth Rate: What is the Year-over-Year (YoY) growth rate of global video game sales
--from the earliest year to the latest year in the dataset?

WITH year_revenue AS(
SELECT 
	SUM(total_sales) AS total_revenue,
	EXTRACT (YEAR FROM release_date::date) AS year_sale
FROM vgsales
WHERE release_date IS NOT NULL AND release_date != 'Unknown' AND total_sales >0
GROUP BY EXTRACT (YEAR FROM release_date::date)
ORDER BY year_sale ASC
),
yoy_revenue AS(
SELECT 
	year_sale,
	total_revenue AS current_revenue,
	LAG(total_revenue) OVER (ORDER BY year_sale) AS previous_revenue
FROM year_revenue
)
SELECT 
	year_sale,
	ROUND(current_revenue::numeric,2),
	ROUND((100 * (current_revenue - previous_revenue) / previous_revenue)::numeric,2) AS yearly_growth_ptg
FROM yoy_revenue
ORDER BY year_sale;

