
/* =====================================================
   RETAIL SALES ANALYSIS PROJECT - COMPLETE SQL FILE
   Dataset: RetailTransactions.csv
   ===================================================== */

/* ---------- DATABASE CREATION ---------- */
CREATE DATABASE IF NOT EXISTS RetailDB;
USE RetailDB;

/* ---------- TABLE CREATION ---------- */
DROP TABLE IF EXISTS RetailTransactions;

CREATE TABLE RetailTransactions (
    TransactionID VARCHAR(10),
    Date DATE,
    ProductName VARCHAR(50),
    Category VARCHAR(30),
    Region VARCHAR(20),
    SalesChannel VARCHAR(20),
    Quantity INT,
    UnitPrice INT,
    TotalAmount INT,
    PaymentMode VARCHAR(20),
    CustomerID VARCHAR(10)
);

/* ---------- LOAD CSV DATA ---------- */
/*
INSTRUCTIONS:
1. Keep RetailTransactions.csv in the same directory or provide full path.
2. Enable local_infile if required:
   SET GLOBAL local_infile = 1;
*/

LOAD DATA LOCAL INFILE "C:\Users\Hanee\Downloads\RetailTransactions.csv"
INTO TABLE RetailTransactions
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

/* =====================================================
   ANALYSIS QUERIES
   ===================================================== */

/* 1. Total Sales Amount per Region */
SELECT Region, SUM(TotalAmount) AS TotalSales
FROM RetailTransactions
GROUP BY Region;

/* 2. Top 5 Best-Selling Products by Revenue */
SELECT ProductName, SUM(TotalAmount) AS Revenue
FROM RetailTransactions
GROUP BY ProductName
ORDER BY Revenue DESC
LIMIT 5;

/* 3. Monthly Sales Trend */
SELECT 
    MONTH(Date) AS Month,
    SUM(TotalAmount) AS MonthlySales
FROM RetailTransactions
GROUP BY Month
ORDER BY Month;

/* 4. Region-wise Contribution Percentage */
SELECT 
    Region,
    ROUND(
        SUM(TotalAmount) * 100 / 
        (SELECT SUM(TotalAmount) FROM RetailTransactions), 2
    ) AS ContributionPercentage
FROM RetailTransactions
GROUP BY Region;

/* 5. Online vs Offline Sales Comparison */
SELECT SalesChannel, SUM(TotalAmount) AS Sales
FROM RetailTransactions
GROUP BY SalesChannel;

/* 6. Category-wise Monthly Sales Trend */
SELECT 
    Category,
    MONTH(Date) AS Month,
    SUM(TotalAmount) AS Sales
FROM RetailTransactions
GROUP BY Category, Month
ORDER BY Category, Month;

/* 7. Customers with More Than 3 Purchases */
SELECT 
    CustomerID,
    COUNT(TransactionID) AS PurchaseCount
FROM RetailTransactions
GROUP BY CustomerID
HAVING PurchaseCount > 3;

/* =====================================================
   KPI QUERIES FOR DASHBOARD
   ===================================================== */

-- Total Revenue
SELECT SUM(TotalAmount) AS TotalRevenue FROM RetailTransactions;

-- Total Transactions
SELECT COUNT(*) AS TotalTransactions FROM RetailTransactions;

-- Unique Customers
SELECT COUNT(DISTINCT CustomerID) AS UniqueCustomers FROM RetailTransactions;

-- Average Order Value
SELECT ROUND(AVG(TotalAmount),2) AS AverageOrderValue FROM RetailTransactions;
