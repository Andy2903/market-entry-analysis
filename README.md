# Market-entry-analysis & Competitor Analysis
An end-to-end data analytics project evaluating **111K+ multi-channel marketing campaign records** across two leading beauty e-commerce competitors to optimize channel budget allocation, campaign duration, and funnel conversion for a new market entrant.

## 📌 Project Objective & Problem Statement
Entering a competitive beauty e-commerce market requires data-driven clarity on where to spend acquisition budgets and how to convert traffic efficiently without burning ad spend.

Using consolidated multi-channel campaign data across two major beauty retail competitors, this project standardizes raw records in **Python**, builds a relational analytics layer in **SQL Server**, and delivers an executive **Power BI** dashboard. The ultimate goal is to identify high-ROI marketing channels, optimal campaign durations, and funnel drop-off bottlenecks to guide launch strategy.

## Dashboard Preview
<img width="1352" height="807" alt="image" src="https://github.com/user-attachments/assets/92b7a697-af82-4238-8dd8-036e2aec8e60" />

## 🛠️ Tech Stack & Project Workflow
* **Data Cleaning & ETL (Python):**
  * Merged **111,110 campaign records** across two competitor datasets, standardized column schemas and data types, and parsed multi-channel strings into **6 atomic binary flags** (Email, Facebook, Google, Instagram, WhatsApp, YouTube) using `Pandas`.
  * Automated database ingestion directly into SQL Server using `SQLAlchemy`.
  * **Core file:** `market_analysis.ipynb`
* **Relational Modeling & Business Queries (SQL Server):**
  * Designed a structured `camp_data` table and built a reporting view (`campaign_performance`) alongside **7 analytical SQL queries** utilizing CTEs, `UNION ALL`, `CASE` bucketing, and window functions (`LAG`) for month-over-month growth tracking.
  * **Core file:** `Market_Entry_Analysis.sql`
* **Data Visualization & Executive Reporting (Power BI):**
  * Connected Power BI to the SQL reporting view and created DAX measures to track **CTR (8.51%)**, **Click-to-Lead Rate (39.99%)**, **Lead-to-Close Rate (55.00%)**, and channel ROI across regional languages and engagement tiers.
  * **Core file:** `Market_Entry_Dashboard.pbix`

## 📊 Key Data Insights & Launch Recommendations
Analyzing **111K+ marketing campaigns** revealed four actionable takeaways for market entry:

* **High-ROI Acquisition Channels:** **Email and Instagram** consistently outperformed all other platforms by generating above-average revenue at below-average acquisition cost, making them the strongest channels for initial launch spend.
* **Funnel Drop-Off Bottleneck:** While ad creatives achieved a strong **8.51% CTR** and captured leads closed at **55.00%**, nearly **60% of clicked traffic dropped off before submitting lead details**—highlighting landing-page hook and opt-in optimization as a top priority.
* **Optimal Campaign Duration:** Medium-to-long campaign cycles (**20–30 days**) generated the highest cumulative ROI compared to short bursts under 10 days, indicating that sustained ad frequency improves conversion efficiency.
* **Engagement & Localization Efficiency:** High-engagement campaigns (`score > 20`) delivered the strongest click-to-conversion rates, while **English, Hindi, and Tamil** campaigns achieved identical, top-tier acquisition efficiency across Tier-2 city segments.
