-- =====================================================
-- Chinook Business Intelligence
-- Phase 3 - Product Analysis
-- =====================================================

--TIPS:
--Popularity → COUNT()
--Revenue → SUM(UnitPrice * Quantity)



--Task 1
--Business Question: Which tracks have been purchased the most?
SELECT
    t.TrackId,
    t.Name AS TrackName,
    COUNT(*) AS TotalPurchases
FROM Track AS t
JOIN InvoiceLine AS il
    ON  t.TrackId=il.TrackId
GROUP BY 
    t.TrackId,
    t.Name
ORDER BY 
    TotalPurchases DESC,
    TrackName; 



--Task 2
--Business Question: Which tracks generated the highest revenue?
SELECT 
    t.TrackId, 
    t.Name AS TrackName,
    ROUND(SUM(il.UnitPrice * il.Quantity), 2) AS Revenue
FROM Track AS t
JOIN InvoiceLine AS il
    ON  t.TrackId=il.TrackId
GROUP BY 
    t.TrackId,
    t.Name
ORDER BY 
    Revenue DESC,
    TrackName
LIMIT 10;


--Task 3
--Business Question: Which music genres are the most popular?
SELECT
    g.Name AS Genre,
    COUNT(*) AS TotalPurchases
From InvoiceLine AS il
JOIN Track AS t
    ON il.TrackId=t.TrackId
JOIN Genre AS G 
    ON t.GenreId=g.GenreId
GROUP BY g.Name
ORDER BY TotalPurchases DESC
LIMIT 10;


--Task 4
--Business Question: Which artists generate the most sales revenue?
SELECT
    a.ArtistId,
    a.Name AS ArtistName,
    ROUND(SUM(il.UnitPrice * il.Quantity), 2) AS Revenue
FROM InvoiceLine AS il
JOIN Track AS t
    ON il.TrackId = t.TrackId
JOIN Album AS al
    ON t.AlbumId = al.AlbumId
JOIN Artist AS a
    ON al.ArtistId = a.ArtistId
GROUP BY
    a.ArtistId,
    a.Name
ORDER BY
    Revenue DESC
LIMIT 10;

