-- View: Store Revenue Summary
CREATE VIEW store_revenue AS
SELECT Store, SUM(Weekly_Sales) AS total_revenue
FROM sales_train
GROUP BY Store;

-- Stored Procedure: Get Revenue by Store Input
DELIMITER //
CREATE PROCEDURE GetRevenueByStore(IN storeId INT)
BEGIN
    SELECT Store, SUM(Weekly_Sales) AS total_revenue
    FROM sales_train
    WHERE Store = storeId
    GROUP BY Store;
END //
DELIMITER ;
