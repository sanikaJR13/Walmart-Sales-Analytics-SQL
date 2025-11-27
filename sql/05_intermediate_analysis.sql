
##-----Intermediate Analysis--------------------------------------------------
#Total Revenue by Store

SELECT 
    Store,
    ROUND(SUM(Weekly_Sales),2) AS total_revenue
FROM sales_train
GROUP BY Store
ORDER BY total_revenue DESC;

#Total Revenue by Department
SELECT 
    Dept,
    ROUND(SUM(Weekly_Sales),2) AS dept_revenue
FROM sales_train
GROUP BY Dept
ORDER BY dept_revenue DESC;

#Monthly Sales Trend (Time-Series)
SELECT 
    DATE_FORMAT(Date, '%Y-%m') AS Month,
    ROUND(SUM(Weekly_Sales),2) AS total_sales
FROM sales_train
GROUP BY Month
ORDER BY Month;

#Yearly Sales Trend
SELECT 
    YEAR(Date) AS Year,
    ROUND(SUM(Weekly_Sales),2) AS yearly_sales
FROM sales_train
GROUP BY Year
ORDER BY Year;

#Revenue by Store Type (Joining stores + sales_train)
SELECT 
    s.Type AS store_type,
    ROUND(SUM(t.Weekly_Sales),2) AS total_revenue
FROM sales_train t
JOIN stores s ON t.Store = s.Store
GROUP BY s.Type
ORDER BY total_revenue DESC;


#Average Sales During Holidays vs Non-Holidays

SELECT 
    CASE WHEN IsHoliday = 1 THEN 'Holiday' ELSE 'Normal Week' END AS Week_Type,
    ROUND(AVG(Weekly_Sales),2) AS avg_sales
FROM sales_train
GROUP BY IsHoliday;

#Which month has the highest sales?

SELECT 
    DATE_FORMAT(Date, '%Y-%m') AS Month,
    ROUND(SUM(Weekly_Sales),2) AS total_sales
FROM sales_train
GROUP BY Month
ORDER BY total_sales DESC
LIMIT 1;

#Revenue + Weather Impact (JOIN with features)
SELECT 
    t.Store,
    ROUND(AVG(t.Weekly_Sales),2) AS avg_sales,
    ROUND(AVG(f.Temperature),2) AS avg_temp
FROM sales_train t
JOIN features f
    ON t.Store = f.Store AND t.Date = f.Date
GROUP BY t.Store
ORDER BY avg_temp DESC;

#Impact of Fuel Prices on Sales (JOIN features + sales)
SELECT
    ROUND(AVG(f.Fuel_Price),3) AS avg_fuel_price,
    ROUND(AVG(t.Weekly_Sales),2) AS avg_sales
FROM sales_train t
JOIN features f
    ON t.Store = f.Store AND t.Date = f.Date;

#CPI & Sales Relationship
SELECT
    ROUND(AVG(f.CPI),2) AS avg_cpi,
    ROUND(AVG(t.Weekly_Sales),2) AS avg_sales
FROM sales_train t
JOIN features f
    ON t.Store = f.Store AND t.Date = f.Date;


SELECT VERSION();
