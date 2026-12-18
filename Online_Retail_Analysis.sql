
-- =====================================================
-- PROJECT: Online Retail Sales & Customer Behaviour Analysis
-- SECTION 1: Monthly Revenue Analysis
-- PURPOSE: Identify monthly revenue trends across 2009–2011.
-- NOTE: December 2011 contains partial-month data.
-- =====================================================


USE CustomerAnalytics;
GO

SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT Invoice) AS Total_Invoices,
    COUNT(DISTINCT CustomerID) AS Total_Customers,
    SUM(Revenue) AS Total_Revenue
FROM dbo.online_retail_sales_v2;
SELECT
    YEAR(InvoiceDate) AS Sales_Year,
    MONTH(InvoiceDate) AS Sales_Month,
    SUM(Revenue) AS Monthly_Revenue
FROM dbo.online_retail_sales_v2

-- Group sales by year and month
GROUP BY
    YEAR(InvoiceDate),
    MONTH(InvoiceDate)

-- Display results in chronological order
ORDER BY
    Sales_Year,
    Sales_Month;


-- =====================================================
-- SECTION 2: Country-wise Revenue Analysis
-- PURPOSE: Identify countries contributing the most revenue.
-- =====================================================

SELECT
    Country,
    SUM(Revenue) AS Total_Revenue,
    COUNT(DISTINCT Invoice) AS Total_Invoices,
    COUNT(DISTINCT CustomerID) AS Total_Customers

FROM dbo.online_retail_sales_v2

GROUP BY Country

-- Rank countries by revenue, highest first
ORDER BY Total_Revenue DESC;



-- =====================================================
-- SECTION 3: Top 10 Products by Revenue
-- PURPOSE: Identify the products generating the highest revenue.
-- NOTE: Exclude service and postage entries from product rankings.
-- =====================================================

SELECT TOP 10
    Description,
    SUM(Quantity) AS Total_Quantity_Sold,
    SUM(Revenue) AS Total_Revenue

FROM dbo.online_retail_sales_v2

WHERE UPPER(LTRIM(RTRIM(Description))) NOT IN
    ('MANUAL', 'POSTAGE', 'DOTCOM POSTAGE')

GROUP BY Description

ORDER BY Total_Revenue DESC;



-- =====================================================
-- SECTION 4: Top 10 Products by Quantity Sold
-- PURPOSE: Identify the most frequently purchased products
-- based on total units sold.
-- =====================================================

SELECT TOP 10
    Description,
    SUM(Quantity) AS Total_Quantity_Sold,
    SUM(Revenue) AS Total_Revenue

FROM dbo.online_retail_sales_v2

WHERE UPPER(LTRIM(RTRIM(Description))) NOT IN
    ('MANUAL', 'POSTAGE', 'DOTCOM POSTAGE')

GROUP BY Description

ORDER BY Total_Quantity_Sold DESC;



-- =====================================================
-- SECTION 5: Customer Purchase Frequency Analysis
-- PURPOSE: Classify customers based on their total invoices.
-- One-time: 1 invoice
-- Occasional: 2–5 invoices
-- Frequent: 6 or more invoices
-- =====================================================

WITH CustomerOrders AS
(
    SELECT
        CustomerID,
        COUNT(DISTINCT Invoice) AS Total_Orders
    FROM dbo.online_retail_sales_v2
    WHERE CustomerID IS NOT NULL
    GROUP BY CustomerID
)

SELECT
    CASE
        WHEN Total_Orders = 1 THEN 'One-time'
        WHEN Total_Orders BETWEEN 2 AND 5 THEN 'Occasional'
        ELSE 'Frequent'
    END AS Customer_Segment,

    COUNT(*) AS Customer_Count

FROM CustomerOrders

GROUP BY
    CASE
        WHEN Total_Orders = 1 THEN 'One-time'
        WHEN Total_Orders BETWEEN 2 AND 5 THEN 'Occasional'
        ELSE 'Frequent'
    END

ORDER BY Customer_Count DESC;



-- =====================================================
-- SECTION 6: Repeat-Month Customer Analysis
-- PURPOSE: Identify customers who purchased in multiple months.
-- NOTE: This measures repeat-month activity, not cohort retention.
-- =====================================================

WITH CustomerMonths AS
(
    SELECT DISTINCT
        CustomerID,
        YEAR(InvoiceDate) AS Purchase_Year,
        MONTH(InvoiceDate) AS Purchase_Month
    FROM dbo.online_retail_sales_v2
    WHERE CustomerID IS NOT NULL
),

CustomerMonthCounts AS
(
    SELECT
        CustomerID,
        COUNT(*) AS Active_Months
    FROM CustomerMonths
    GROUP BY CustomerID
)

SELECT
    COUNT(*) AS Total_Customers,

    SUM(CASE
        WHEN Active_Months > 1 THEN 1
        ELSE 0
    END) AS Multi_Month_Customers,

    CAST(
        100.0 * SUM(CASE
            WHEN Active_Months > 1 THEN 1
            ELSE 0
        END) / COUNT(*)
        AS DECIMAL(5,2)
    ) AS Repeat_Month_Percentage

FROM CustomerMonthCounts;



-- =====================================================
-- SECTION 7: Average Order Value Analysis
-- PURPOSE: Calculate the average revenue generated per invoice.
-- Formula: Total Revenue / Total Invoices
-- NOTE: AOV is calculated per invoice, not per customer.
-- =====================================================

SELECT
    SUM(Revenue) AS Total_Revenue,
    COUNT(DISTINCT Invoice) AS Total_Invoices,

    CAST(
        SUM(Revenue) / COUNT(DISTINCT Invoice)
        AS DECIMAL(18,2)
    ) AS Average_Order_Value

FROM dbo.online_retail_sales_v2;



-- =====================================================
-- SECTION 8: Monthly Average Order Value Analysis
-- PURPOSE: Compare average invoice value across months.
-- NOTE: December 2011 is a partial month.
-- =====================================================

SELECT
    YEAR(InvoiceDate) AS Sales_Year,
    MONTH(InvoiceDate) AS Sales_Month,

    COUNT(DISTINCT Invoice) AS Total_Invoices,

    SUM(Revenue) AS Total_Revenue,

    CAST(
        SUM(Revenue) / COUNT(DISTINCT Invoice)
        AS DECIMAL(18,2)
    ) AS Average_Order_Value

FROM dbo.online_retail_sales_v2

GROUP BY
    YEAR(InvoiceDate),
    MONTH(InvoiceDate)

ORDER BY
    Sales_Year,
    Sales_Month;


    
-- =====================================================
-- SECTION 9: Top Customers by Average Order Value
-- PURPOSE: Identify customers with the highest average
-- spending per invoice.
-- CONDITION: Include customers with at least 5 invoices
-- to avoid misleading results from very few purchases.
-- =====================================================

SELECT
    CustomerID,
    COUNT(DISTINCT Invoice) AS Total_Invoices,
    SUM(Revenue) AS Total_Revenue,

    CAST(
        SUM(Revenue) / COUNT(DISTINCT Invoice)
        AS DECIMAL(18,2)
    ) AS Average_Order_Value

FROM dbo.online_retail_sales_v2

WHERE CustomerID IS NOT NULL

GROUP BY CustomerID

HAVING COUNT(DISTINCT Invoice) >= 5

ORDER BY Average_Order_Value DESC;


-- =====================================================
-- SECTION 10: Customer Acquisition Trend
-- PURPOSE: Identify the month of each customer's
-- first observed purchase in the dataset.
-- NOTE: First observed purchase does not necessarily
-- mean the customer's first-ever purchase.
-- =====================================================

WITH FirstPurchase AS
(
    SELECT
        CustomerID,
        MIN(InvoiceDate) AS First_Purchase_Date
    FROM dbo.online_retail_sales_v2
    WHERE CustomerID IS NOT NULL
    GROUP BY CustomerID
)

SELECT
    YEAR(First_Purchase_Date) AS Acquisition_Year,
    MONTH(First_Purchase_Date) AS Acquisition_Month,
    COUNT(*) AS New_Customers

FROM FirstPurchase

GROUP BY
    YEAR(First_Purchase_Date),
    MONTH(First_Purchase_Date)

ORDER BY
    Acquisition_Year,
    Acquisition_Month;



-- =====================================================
-- SECTION 11: Final Data Quality Validation
-- PURPOSE: Check whether the final sales table contains
-- invalid quantity, price, or revenue values.
-- =====================================================

SELECT
    COUNT(*) AS Total_Rows,

    SUM(CASE
        WHEN Quantity <= 0 THEN 1
        ELSE 0
    END) AS Invalid_Quantity_Rows,

    SUM(CASE
        WHEN Price <= 0 THEN 1
        ELSE 0
    END) AS Invalid_Price_Rows,

    SUM(CASE
        WHEN Revenue <= 0 THEN 1
        ELSE 0
    END) AS Invalid_Revenue_Rows

FROM dbo.online_retail_sales_v2;
