##-----Basic Analysis--------------------------------------------------

-- total stores, unique departments, total sales rows
SELECT COUNT(*) AS total_stores FROM stores;
SELECT COUNT(DISTINCT Dept) AS total_departments FROM sales_train;
SELECT COUNT(*) AS total_sales_records FROM sales_train;
# First and last sale date in the training data
SELECT MIN(Date) AS start_date, MAX(Date) AS end_date
FROM sales_train;

#Total revenue (sum of weekly sales)
SELECT FORMAT(SUM(Weekly_Sales),2) AS total_revenue
FROM sales_train;


#Holiday vs non-holiday week counts and average sales
SELECT 
  CASE WHEN IsHoliday=1 THEN 'Holiday' ELSE 'Non-Holiday' END AS week_type,
  COUNT(*) AS num_weeks,
  ROUND(AVG(Weekly_Sales),2) AS avg_weekly_sales
FROM sales_train
GROUP BY IsHoliday;


#first 10 rows of the sales table

SELECT * FROM sales_train
ORDER BY Date, Store, Dept
LIMIT 10;

#Count rows per table (sanity)
SELECT 'stores' AS table_name, COUNT(*) AS rows FROM stores
UNION ALL
SELECT 'features', COUNT(*) FROM features
UNION ALL
SELECT 'sales_train', COUNT(*) FROM sales_train
UNION ALL
SELECT 'sales_test', COUNT(*) FROM sales_test;

