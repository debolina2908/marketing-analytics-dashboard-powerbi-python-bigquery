# marketing-analytics-dashboard-powerbi-python-bigquery
A Marketing Performance Dashboard built using Power BI, analyzing sessions, revenue, device mix, and channel performance
Marketing Performance Dashboard — Power BI, BigQuery & Python

This project delivers a complete Marketing Performance Analytics Dashboard built using Power BI, with data extracted from Google BigQuery and cleaned using Python (Pandas).

The dashboard provides an interactive, insight-driven view of how marketing channels, devices, and countries contribute to website performance, revenue, and user behavior.

🚀 Business Questions Answered

✔ Which channels drive the highest revenue and sessions?
✔ How do sessions and revenue trend over the month?
✔ Which countries bring the most traffic?
✔ What is the device usage distribution?
✔ Where do users drop off in the marketing funnel?
✔ What key metrics indicate marketing performance efficiency?

📊 Dashboard Features
1. Executive KPI Summary

Total Sessions

Total Revenue (USD)

Avg Bounce Rate

Avg Conversion Rate

Pages per Session

2. Visuals Included

📈 Time Series: Sessions & Revenue over time

📊 Bar Chart: Channel performance (Sessions vs Revenue)

🍩 Donut Chart: Device breakdown

🌍 Top Countries: Highest traffic sources

🔽 Marketing Funnel: Sessions → Pageviews → Transactions

🔎 Key Insights Panel: Automatically curated insights for stakeholders

3. Interactive Filters

Date Range

Channel Group

Device Type

Country

🛠 Tech Stack Used
🔹 Power BI

Data modeling

DAX calculations

Interactive dashboarding

Custom visuals & formatting

🔹 Google BigQuery (SQL)

Used to query, aggregate, and extract raw marketing dataset, including:

Channel groups

User engagement metrics

Revenue + transaction data

Country & device information

SQL operations performed:

Data extraction

Filtering

Aggregations

Metric calculations (conversion rate, bounce rate, etc.)

🔹 Python (Pandas)

Used for data cleaning and preprocessing, including:

Handling missing values

Column formatting

Date transformations

Exporting clean CSV for Power BI

Scripts used Pandas, NumPy, and standard data-cleaning workflows.

📁 Repository Contents
File	Description
Marketing Analytics Dashboard.pbix	Final Power BI dashboard
marketing_data_clean.csv	Cleaned dataset (Python output)
Query 1.sql	SQL query used in Google BigQuery
Marketing Dashboard.png	Screenshot of the dashboard
README.md	Project documentation
📈 Key Insights (Examples from Dashboard)

Direct channel drives 70%+ of total revenue, making it the most profitable acquisition source.

Sessions peaked mid-July, indicating seasonal or campaign-driven spikes.

Mobile contributes 32% of sessions, but has the lowest conversion efficiency.

United States generates the highest traffic, followed by India and the UK.

Conversion rate is 20.85%, indicating strong transactional behavior but room for optimization.

🎯 Why This Project Matters

This dashboard demonstrates skills in:

Real-world marketing analytics

End-to-end data pipeline creation

SQL → Python → Power BI workflow

Turning raw data into executive-ready insights

BI storytelling and clean UI/UX dashboard design

👤 Author

Debolina — Data Analyst | Marketing Analytics | Business Intelligence
