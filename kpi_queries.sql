-- Retail Sales Business Analytics: KPI queries (SQLite)
-- Table: sales (loaded from the cleaned CSV by notebooks/01_data_preparation_and_kpis.ipynb)
-- Rules match the Power BI measures:
--   Sales KPIs use rows where Transaction_Type = 'Sale', Quantity > 0 and UnitPrice > 0
--   Net revenue uses every row, so returns and cancellations reduce it

-- 1. Net transaction revenue (expected about 9,769,872.05)
SELECT ROUND(SUM(Revenue), 2) AS net_transaction_revenue
FROM sales;

-- 2. Gross sales vs returns
SELECT
    ROUND(SUM(CASE WHEN Revenue > 0 THEN Revenue ELSE 0 END), 2) AS positive_value,
    ROUND(SUM(CASE WHEN Revenue < 0 THEN Revenue ELSE 0 END), 2) AS negative_value
FROM sales;

-- 3. Total sales orders (expected 19,960)
SELECT COUNT(DISTINCT InvoiceNo) AS total_sales_orders
FROM sales
WHERE Transaction_Type = 'Sale' AND Quantity > 0 AND UnitPrice > 0;

-- 4. Total units sold (expected 5,588,376)
SELECT SUM(Quantity) AS total_units_sold
FROM sales
WHERE Transaction_Type = 'Sale' AND Quantity > 0 AND UnitPrice > 0;

-- 5. Total identified customers (expected 4,338)
SELECT COUNT(DISTINCT CustomerID) AS total_identified_customers
FROM sales
WHERE Transaction_Type = 'Sale' AND Quantity > 0 AND UnitPrice > 0
  AND CustomerID IS NOT NULL AND CustomerID <> '';

-- 6. Repeat vs one-time customers and repeat purchase rate
--    (expected 2,845 repeat, 1,493 one-time, 65.58%)
WITH customer_orders AS (
    SELECT CustomerID, COUNT(DISTINCT InvoiceNo) AS orders
    FROM sales
    WHERE Transaction_Type = 'Sale' AND Quantity > 0 AND UnitPrice > 0
      AND CustomerID IS NOT NULL AND CustomerID <> ''
    GROUP BY CustomerID
)
SELECT
    SUM(CASE WHEN orders > 1 THEN 1 ELSE 0 END) AS repeat_customers,
    SUM(CASE WHEN orders = 1 THEN 1 ELSE 0 END) AS one_time_customers,
    ROUND(100.0 * SUM(CASE WHEN orders > 1 THEN 1 ELSE 0 END) / COUNT(*), 2) AS repeat_purchase_rate_pct
FROM customer_orders;

-- 7. Average order value
SELECT ROUND(
    (SELECT SUM(Revenue) FROM sales) /
    (SELECT COUNT(DISTINCT InvoiceNo) FROM sales
     WHERE Transaction_Type = 'Sale' AND Quantity > 0 AND UnitPrice > 0), 2
) AS average_order_value;

-- 8. Monthly net revenue
SELECT strftime('%Y-%m', InvoiceDate) AS year_month,
       ROUND(SUM(Revenue), 2) AS net_revenue
FROM sales
GROUP BY year_month
ORDER BY year_month;

-- 9. Top 10 products by net revenue (postage, fees and manual adjustments excluded)
SELECT Description, ROUND(SUM(Revenue), 2) AS net_revenue
FROM sales
WHERE StockCode NOT IN ('POST', 'DOT', 'C2', 'M', 'm', 'AMAZONFEE', 'CRUK',
                        'BANK CHARGES', 'D', 'S', 'B', 'PADS')
GROUP BY Description
ORDER BY net_revenue DESC
LIMIT 10;

-- 10. Top 10 countries by net revenue
SELECT Country, ROUND(SUM(Revenue), 2) AS net_revenue
FROM sales
GROUP BY Country
ORDER BY net_revenue DESC
LIMIT 10;

-- 11. Top 10 countries excluding the UK
SELECT Country, ROUND(SUM(Revenue), 2) AS net_revenue
FROM sales
WHERE Country <> 'United Kingdom'
GROUP BY Country
ORDER BY net_revenue DESC
LIMIT 10;

-- 12. Cancellation rows (expected 9,288)
SELECT COUNT(*) AS cancellation_rows
FROM sales
WHERE Transaction_Type = 'Cancellation';
