-- =====================================================
-- Chinook Business Intelligence
-- Phase 1 - Database Exploration
-- =====================================================


-- Task 1
-- Business Question:
-- What tables exist in the database?

SELECT 
    name AS TableName
FROM sqlite_master 
WHERE type = 'table' 
  AND name NOT LIKE 'sqlite_%' --filters out these system tables
ORDER BY name;


-- Task 2
-- Business Question:
-- What is the structure of the Invoice table?

PRAGMA table_info('InvoiceLine');

PRAGMA foreign_key_list('Invoice');

SELECT *
FROM InvoiceLine
LIMIT 5;

