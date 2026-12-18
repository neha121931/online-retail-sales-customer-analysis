# Online Retail Sales & Customer Behaviour Analysis (2009–2011)

## Project Overview
This project analyzes online retail transaction data from 2009 to 2011 to understand sales performance, product trends, geographical revenue distribution, and customer purchasing behaviour.

The objective is to identify meaningful business insights that can help understand revenue trends and customer purchasing patterns.

## Tools & Technologies
- **SQL Server:** Data exploration, cleaning, validation, and analysis.
- **Python (Google Colab):** Data analysis, aggregation, and visualization.
- **Power BI:** Interactive dashboard development.
- **Excel:** Initial data inspection and preparation.

## Dataset
- **Source:** UCI Online Retail II dataset.
- **Period:** December 2009 – December 2011.
- **Original records:** 1,067,371.
- **Final cleaned sales records:** 1,007,913.
- **Unique invoices:** 40,077.
- **Identified customers:** 5,878.

## Data Cleaning & Preparation
The following steps were performed:
- Combined the two dataset periods.
- Examined missing customer IDs and descriptions.
- Identified duplicate records.
- Separated cancelled invoices and return/credit transactions.
- Excluded non-positive quantities and prices from the final sales analysis.
- Excluded service and postage entries from product rankings.
- Retained the original data separately for reference.

## Key Business Questions
1. How did revenue change over time?
2. Which countries generated the highest revenue?
3. Which products generated the most revenue?
4. Which products sold the highest quantities?
5. How frequently did customers purchase?
6. What percentage of customers purchased in multiple months?
7. How did average order value change over time?

## Key Findings

- **Total Revenue:** £20,476,260.45
- **Total Invoices:** 40,077
- **Unique Customers:** 5,878
- **Average Order Value:** £510.92
- **Top Revenue Country:** United Kingdom
- **Top Revenue Product:** Regency Cake Stand 3 Tier
- **Top Quantity Product:** World War 2 Gliders Assorted Designs
- **Repeat-Month Customers:** 4,100 (69.75%)

### Customer Segments
| Segment | Customers |
|---|---:|
| One-time | 1,623 |
| Occasional | 2,454 |
| Frequent | 1,801 |

## Dashboard
![Online Retail Power BI Dashboard](online-retail-dashboard.png)
The Power BI dashboard includes:
- Revenue, invoice, customer, and AOV KPIs.
- Monthly revenue trends.
- Top 10 countries by revenue.
- Top 10 products by revenue.
- Customer purchase frequency segments.
- Customer segment distribution.
- Country and date slicers.

## Project Files
- `Online_Retail_Analysis.sql` – SQL analysis queries.
- Python notebook (`.ipynb`) – Data analysis and visualizations.
- Power BI dashboard (`.pbix`) – Interactive business dashboard.

## Important Notes & Limitations
- December 2011 contains partial-month data and should not be compared directly with complete months.
- First observed purchase is not necessarily a customer's first-ever purchase.
- Repeat-month percentage measures purchases across multiple calendar months, not traditional cohort retention.
- Customer segment counts were calculated separately and are not dynamically recalculated by the Power BI slicers.
- Exact duplicate rows were removed as a cleaning assumption; the original dataset was retained.

## Conclusion
This project demonstrates an end-to-end data analysis workflow, from data preparation and SQL analysis to Python-based exploration and Power BI visualization. It provides insights into sales performance, product popularity, geographical revenue distribution, and customer purchasing behaviour.
