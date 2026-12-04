# Retail Sales Business Analytics

Analysis of a UK online retailer's transactions (1 Dec 2010 to 9 Dec 2011). The KPIs are calculated three times, in Power BI, Python and SQL, and all three give the same results.

![Dashboard](images/dashboard.png)

## Business questions

1. How did monthly revenue change across the year, and when is the peak season?
2. Which products bring in the most revenue?
3. Which countries matter most outside the UK?
4. How many customers come back to buy again?

## Dataset

Online Retail dataset from the UCI Machine Learning Repository (CC BY 4.0).
Source: https://archive.ics.uci.edu/dataset/352/online+retail

541,909 invoice lines from a UK-based gift retailer that sells mostly to wholesalers. The raw file is not stored in this repo. Download it from the link above and save it as `data/Online Retail.xlsx`.

## Tools

- Power BI for the interactive dashboard and DAX measures
- Python (pandas, matplotlib) for data preparation, charts and checking the KPIs
- SQL (SQLite) for the same KPI queries

## Project structure

```
retail-sales-business-analytics/
├── notebooks/
│   └── 01_data_preparation_and_kpis.ipynb
├── sql/
│   └── kpi_queries.sql
├── powerbi/
│   └── retail_sales_dashboard.pbix
├── images/
│   └── dashboard.png
├── requirements.txt
└── README.md
```

## Data preparation

- Removed 2,517 rows with zero or negative unit price (541,909 rows down to 539,392)
- Stored CustomerID as text and InvoiceDate as a date
- Added Revenue = Quantity x UnitPrice
- Added a Transaction_Type column that flags invoices starting with "C" as cancellations (9,288 rows)
- Kept returns and cancellations as negative values, so net revenue reflects them: £10.67M of sales minus £0.90M of returns gives £9.77M net
- Sales KPIs count only rows with a positive quantity and price
- Customer KPIs leave out the 132,603 rows that have no CustomerID
- Postage, carriage, Amazon fees and manual adjustments are left out of the product ranking because they are not products

## Key metrics

| Metric | Value |
|---|---|
| Net transaction revenue | £9,769,872 |
| Sales orders | 19,960 |
| Units sold | 5,588,376 |
| Average order value | £489.47 |
| Identified customers | 4,338 |
| Repeat customers | 2,845 |
| One-time customers | 1,493 |
| Repeat purchase rate | 65.58% |

The notebook ends with a table that compares each KPI across Python, SQL and Power BI. All seven match.

## Findings

- Revenue stays between about £0.5M and £0.75M a month until August 2011, then rises to £1.02M in September, £1.07M in October and a peak of £1.46M in November. This fits a gift wholesaler whose customers stock up for Christmas. December 2011 looks low only because the data stops on 9 December.
- The United Kingdom brings in £8.21M, which is 84% of net revenue. After the UK, the biggest markets are the Netherlands (£285K), EIRE (£263K), Germany (£222K) and France (£197K).
- Regency Cakestand 3 Tier is the top product at £165K, well ahead of White Hanging Heart T-Light Holder (£100K) and Party Bunting (£98K).
- 65.58% of identified customers placed more than one order, which points to a loyal wholesale customer base.

## Recommendations

- Plan stock and staffing for September to November, when monthly revenue reaches more than double the level of the first half of the year.
- Treat the Netherlands, EIRE and Germany as the first markets for growth outside the UK.
- Target the 1,493 one-time customers with a follow-up offer to move them into the repeat group.

## How to run

```bash
git clone https://github.com/deepaklc87/retail-sales-business-analytics.git
cd retail-sales-business-analytics
pip install -r requirements.txt
```

1. Download the dataset and save it as `data/Online Retail.xlsx`.
2. Open `notebooks/01_data_preparation_and_kpis.ipynb` and run all cells. It works in Jupyter or Google Colab (on Colab, upload the Excel file and `kpi_queries.sql` first).
3. Open `powerbi/retail_sales_dashboard.pbix` in Power BI Desktop.

## Author

Deepak Laxman Chavan, MSc Business Analytics, Cardiff University
[LinkedIn](https://www.linkedin.com/in/deepak-chavan87)
