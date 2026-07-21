-- =====================================================
-- Chinook Business Intelligence
-- Phase 2 - Customer Analysis
-- =====================================================

--Task 1
-- Business Question: How many customers do we have?
SELECT 
    COUNT(*) AS TotalCustomers
FROM Customer;


--Task 2
--Business Question: Which countries do our customers come from?
SELECT DISTINCT 
    Country
FROM Customer
ORDER BY Country ASC;

--Task 3
--Business Question:How many customers do we have in each country?
SELECT 
    Country,
    COUNT(*) AS TotalCustomers
FROM Customer
GROUP BY Country
ORDER BY 
    TotalCustomers DESC,
    Country ASC;


--Task 4
--Business Question: Who are our top 10 customers by total spending?
SELECT
    c.CustomerId,
    c.FirstName || ' ' || c.LastName AS CustomerName,
    ROUND(SUM(i.Total), 2) AS TotalSpent
FROM Customer AS c
JOIN Invoice AS i
    ON c.CustomerId = i.CustomerId
GROUP BY
    c.CustomerId,
    c.FirstName,
    c.LastName
ORDER BY
    TotalSpent DESC
LIMIT 10;


--Task 5
--Business Question: What is the average amount spent per customer?
SELECT
    ROUND(AVG(TotalSpent), 2) AS AverageCustomerSpending
FROM
(
    -- CUSTOMER-004 logic goes here
    SELECT
    CustomerId,
    SUM(Total) AS TotalSpent
FROM Invoice 
GROUP BY
    CustomerId
) AS CustomerTotals;


--Task 6
--Business Question: Which customers have never made a purchase?
SELECT
    c.CustomerId,
    c.FirstName || ' ' || c.LastName AS CustomerName
FROM Customer AS c
LEFT JOIN Invoice AS i
    ON c.CustomerId = i.CustomerId
WHERE i.InvoiceId IS NULL;