##--------Advanced Analysis-------------------------------------------
#Ranking Stores by Total Revenue (Using Window Functions)
SELECT 
    Store,
    ROUND(SUM(Weekly_Sales),2) AS total_sales,
    RANK() OVER (ORDER BY SUM(Weekly_Sales) DESC) AS store_rank
FROM sales_train
GROUP BY Store
ORDER BY store_rank;
