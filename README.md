# Retail Sales Business Analytics

End-to-end analysis of a UK online retailer's transactions (Dec 2010 to Dec 2011) using Python for cleaning, SQL for KPI queries and Power BI for the dashboard.

![Dashboard](images/dashboard.png)

## Business questions

1. How did monthly revenue change across the year, and when is the peak season?
2. Which products bring in the most revenue?
3. Which countries matter most outside the UK?
4. How many customers come back to buy again?

## Dataset

Online Retail dataset from the UCI Machine Learning Repository (CC BY 4.0).
Source: https://archive.ics.uci.edu/dataset/352/online+retail

About 541,000 invoice lines from a UK-based gift retailer that sells mostly to wholesalers. The raw file is not stored in this repo; download it from the link above and place it in `data/raw/`.

## Tools

- Python (pandas, matplotlib) for cleaning and exploratory analysis
- SQL (SQLite) for KPI queries
- Power BI for the interactive dashboard

## Project structure

```
retail-sales-business-analytics/
├── data/
│   ├── raw/              # original file (not committed)
│   └── processed/        # cleaned CSV used by SQL and Power BI
├── notebooks/
│   ├── 01_data_cleaning.ipynb
│   └── 02_exploratory_analysis.ipynb
├── sql/
│   ├── create_tables.sql
│   └── kpi_queries.sql
├── powerbi/
│   └── retail_sales_dashboard.pbix
├── images/
│   └── dashboard.png
├── requirements.txt
└── README.md
```

## Data cleaning steps

- Removed rows with no CustomerID for customer-level metrics
- Removed exact duplicate rows
- Kept cancelled invoices (InvoiceNo starting with "C") so net revenue reflects returns
- Removed rows with zero or negative unit price
- Added Revenue = Quantity x UnitPrice, plus Year, Month and YearMonth columns

## Key metrics

| Metric | Value |
|---|---|
| Net transaction revenue | £9.77M |
| Sales orders | 19,960 |
| Units sold | 5,588,376 |
| Identified customers | 4,338 |
| Repeat customers | 2,845 |
| One-time customers | 1,493 |
| Repeat purchase rate | 65.58% |

## Findings

- Revenue climbs from September and peaks in November 2011 at roughly £1.45M, which fits a gift retailer stocking up for Christmas. The drop in December is because the data stops on 9 December 2011, so it is not a real decline.
- The United Kingdom brings in over £8M of the total. The Netherlands, EIRE, Germany and France are the largest markets after that.
- The top product, Regency Cakestand 3 Tier, earned about £165K, well ahead of the second-placed White Hanging Heart T-Light Holder at about £100K.
- About two in three customers bought more than once, which suggests a loyal wholesale base.

## Recommendations

- Plan stock and staffing for September to November, when demand is highest.
- Look at the Netherlands, EIRE and Germany as the first markets for growth outside the UK.
- Target the 1,493 one-time customers with a follow-up offer to move them into the repeat group.

## How to run

```bash
git clone https://github.com/deepaklc87/retail-sales-business-analytics.git
cd retail-sales-business-analytics
pip install -r requirements.txt
```

1. Download the dataset into `data/raw/`.
2. Run `notebooks/01_data_cleaning.ipynb` to create `data/processed/online_retail_clean.csv`.
3. Run the scripts in `sql/` against the cleaned file.
4. Open `powerbi/retail_sales_dashboard.pbix` in Power BI Desktop.

## Author

Deepak Laxman Chavan, MSc Business Analytics, Cardiff University
[LinkedIn](https://www.linkedin.com/in/deepak-chavan87)
