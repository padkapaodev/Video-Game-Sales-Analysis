# Video Game Sales Analysis

An end-to-end data engineering and analytics project designed to clean, store, analyze, and visualize historical video game sales data. This project leverages **Python (Pandas)** for data preprocessing, **PostgreSQL** for scalable data storage, advanced **SQL Window Functions / CTEs** for deeper business insights, and **Power BI** to deliver an interactive business intelligence dashboard.

---

## 🚀 Project Workflow & Architecture

The project is structured into four main phases, moving seamlessly from raw data to actionable executive insights:

### 1. Data Cleaning & Preprocessing (`Pandas-Cleaning-VGSale.ipynb`)
* **Handling Missing Values:** Cleaned critical columns like `critic_score` and handled missing or unknown fields across dates and names.
* **Database Integration:** Utilized `SQLAlchemy` and `psycopg2` to establish a pipeline that exports the refined `vgsales_main_clean.csv` directly into a local PostgreSQL database instance (`Video-Game-Sales-Analysis`).

### 2. Business Intelligence & SQL Analytics (`SQL-Video-Game-Sales-Analysis.sql`)
* Created highly optimized queries to answer 8 major strategic business questions.
* Implemented advanced PostgreSQL techniques including **Common Table Expressions (CTEs)**, **Window Functions (`RANK()`, `LAG()`, `MIN() OVER()`)**, and complex aggregations.

### 3. Exploratory Data Analysis & Visualization (`Pandas-EDA-VGSale.ipynb`)
* Conducted advanced data exploration utilizing `Matplotlib` and `Seaborn`.
* **Reliable Metrics:** Avoided misleading averages by implementing sample size constraints (e.g., minimum of 5 reviews) and utilizing **median critic scores** to extract true quality benchmarks for top titles.

### 4. Interactive Dashboard & Storytelling (`VGSales-PowerBI-Dashboard.pbix`)
* **Live Connection:** Connected Power BI directly to the PostgreSQL instance to stream cleaned data.
* **Executive KPIs:** Designed high-level KPI cards tracking Global Revenue ($6.61bn), Total Games (64K), and Market Publishers (3K).
* **Dynamic Slicers:** Implemented multi-select filters for *Genres* and *Consoles* allowing stakeholders to drill down into specific micro-markets.

---

## 📊 Dashboard Preview

<!-- TIP: Place your dashboard screenshot inside your repository (e.g., images/dashboard.png) and reference it here -->
![Power BI Dashboard Preview](dashboard.png)

---

## 📊 Business Questions Solved via SQL & Power BI

The analytical assets in this repository answer the following 8 fundamental business questions:

1. **Market Dominance by Platform:** Identifies which gaming consoles generated the highest global revenues and counts how many blockbuster titles (sales > 1M) each platform boasts.
2. **Regional Market Preferences:** Determines the top 3 game genres across North America (NA), Europe (PAL), and Japan (JP) to analyze if Japanese consumer behavior deviates significantly from Western markets.
3. **Publisher Performance & Portfolio Size:** Evaluates the top 10 publishers by global revenue alongside their average sales per game to distinguish between volume-driven vs. blockbuster-driven strategies.
4. **Peak Era Analysis:** Explores the single most lucrative year in the video game industry, isolating the dominating console and genre during that specific market peak.
5. **Platform Longevity & Revenue Trajectory:** Analyzes historical launch-to-peak timelines for legendary systems (like PC, PS2, X360) using partitioning to calculate exactly how many years it took to maximize lifetime revenue.
6. **The "Other" Market Potential:** Measures regional percentage distribution to find hidden revenue opportunities in the "Rest of the World" (Other Sales) market vs. traditional tech giants.
7. **Genre Saturation vs. Revenue Efficiency:** Compares total game counts per genre against average sales per title to highlight highly saturated genres yielding low returns.
8. **Year-over-Year (YoY) Growth Rate:** Calculates the annualized historical growth rate of global video game sales from the earliest available record to the latest.

---

## 🛠️ Tech Stack & Libraries

* **Data Visualization / BI:** Power BI Desktop
* **Database Management System:** PostgreSQL
* **Language:** Python, SQL
* **Data Manipulation:** pandas
* **Data Visualization (Python):** matplotlib, seaborn
* **Database Connectivity:** sqlalchemy, psycopg2

