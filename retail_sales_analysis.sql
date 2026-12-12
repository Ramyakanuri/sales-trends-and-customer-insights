
CREATE DATABASE retail_sales_analytics;

USE retail_sales_analytics;

USE retail_sales_analytics;

SELECT COUNT(*) AS total_rows
FROM retail_sales_prepared;

SELECT *
FROM retail_sales_prepared
LIMIT 5;

USE retail_sales_analytics;

SELECT
    COUNT(*) AS Total_Transactions,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(AVG(Sales), 2) AS Average_Transaction_Value,
    SUM(Quantity) AS Total_Units_Sold,
    ROUND(SUM(`gross income`), 2) AS Total_Gross_Income,
    ROUND(AVG(Rating), 2) AS Average_Customer_Rating
FROM retail_sales_prepared;


-- Step 27: Sales performance by product line

SELECT
    `Product line`,
    COUNT(*) AS Total_Transactions,
    SUM(Quantity) AS Units_Sold,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(
        SUM(Sales) * 100.0 /
        (SELECT SUM(Sales) FROM retail_sales_prepared),
        2
    ) AS Sales_Contribution_Percent
FROM retail_sales_prepared
GROUP BY `Product line`
ORDER BY Total_Sales DESC;


-- Step 28: Branch performance analysis

SELECT
    Branch,
    City,
    COUNT(*) AS Total_Transactions,
    SUM(Quantity) AS Units_Sold,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(AVG(Sales), 2) AS Average_Transaction_Value,
    ROUND(
        SUM(Sales) * 100.0 /
        (SELECT SUM(Sales) FROM retail_sales_prepared),
        2
    ) AS Sales_Contribution_Percent
FROM retail_sales_prepared
GROUP BY Branch, City
ORDER BY Total_Sales DESC;


-- Step 29A: Customer type performance

SELECT
    `Customer type`,
    COUNT(*) AS Total_Transactions,
    SUM(Quantity) AS Units_Sold,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(AVG(Sales), 2) AS Average_Transaction_Value,
    ROUND(
        SUM(Sales) * 100.0 /
        (SELECT SUM(Sales) FROM retail_sales_prepared),
        2
    ) AS Sales_Contribution_Percent
FROM retail_sales_prepared
GROUP BY `Customer type`
ORDER BY Total_Sales DESC;


-- Step 29B: Payment method performance

SELECT
    Payment,
    COUNT(*) AS Total_Transactions,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(AVG(Sales), 2) AS Average_Transaction_Value,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM retail_sales_prepared),
        2
    ) AS Transaction_Share_Percent
FROM retail_sales_prepared
GROUP BY Payment
ORDER BY Total_Transactions DESC;


