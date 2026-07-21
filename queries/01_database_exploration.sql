-- =====================================================
-- Chinook Business Intelligence
-- Phase 1 - Database Exploration
-- =====================================================


-- Task 1
-- What tables exist in the database?

SELECT 
    name AS TableName
FROM sqlite_master 
WHERE type = 'table' 
  AND name NOT LIKE 'sqlite_%' --filters out these system tables
ORDER BY name;


-- Task 2
-- Inspect important table schemas along with their foreign key relationships

PRAGMA table_info('Customer');
PRAGMA foreign_key_list('Customer');

PRAGMA table_info('Invoice');
PRAGMA foreign_key_list('Invoice');

PRAGMA table_info('InvoiceLine');
PRAGMA foreign_key_list('InvoiceLine');

PRAGMA table_info('Track');
PRAGMA foreign_key_list('Track');

-- Task 3
-- Preview the first 5 rowa of the table
SELECT *
FROM InvoiceLine
LIMIT 5;

--Task 4
-- Explore distinct countries

SELECT DISTINCT Country
FROM Customer
ORDER BY Country;
