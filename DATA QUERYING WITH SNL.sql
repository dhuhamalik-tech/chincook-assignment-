/*
====================================================
Chinook Database Assignment
Student: [Dhuha Malik]
Course: [SKILLSU - SQL QUERIES]
Date: [5/7/2026]

Description:
This script contains solutions for the Chinook SQL assignment.
Each query is commented for clarity.
====================================================
*/

----------------------------------------------------
-- TASK 1: Basic Queries and Filtering
----------------------------------------------------

-- 1. List all tracks that cost more than $0.99
SELECT *
FROM Track
WHERE UnitPrice > 0.99;


-- 2. List all tracks with the word "Love" in their name
SELECT *
FROM Track
WHERE Name LIKE '%Love%';


-- 3. Show all employees who are Sales Agents
SELECT *
FROM Employee
WHERE Title = 'Sales Support Agent';



----------------------------------------------------
-- TASK 2: Advanced Filtering and Sorting
----------------------------------------------------

-- 4. List all tracks that are between 5 and 10 minutes long.
-- Milliseconds:
-- 5 minutes = 300000 ms
-- 10 minutes = 600000 ms

SELECT Name, Milliseconds
FROM Track
WHERE Milliseconds BETWEEN 300000 AND 600000
ORDER BY Milliseconds;


-- 5. Find all customers whose first name starts with 'A'
-- and sort them by country.

SELECT FirstName,
       LastName,
       Country
FROM Customer
WHERE FirstName LIKE 'A%'
ORDER BY Country;


-- 6. List all invoices from 2009,
-- sorted by total amount (highest to lowest).

SELECT InvoiceId,
       CustomerId,
       InvoiceDate,
       Total
FROM Invoice
WHERE InvoiceDate LIKE '2009%'
ORDER BY Total DESC;



----------------------------------------------------
-- TASK 3: Aggregation and Grouping
----------------------------------------------------

-- 7. Find the total number of tracks in each album.

SELECT AlbumId,
       COUNT(*) AS TotalTracks
FROM Track
GROUP BY AlbumId
ORDER BY TotalTracks DESC;


-- 8. Show the total sales amount for each country.

SELECT BillingCountry,
       SUM(Total) AS TotalSales
FROM Invoice
GROUP BY BillingCountry
ORDER BY TotalSales DESC;



----------------------------------------------------
-- TASK 4: Multiple Table Operations
----------------------------------------------------

-- 9. Show all albums with their artist names.
-- Uses an INNER JOIN between Album and Artist.

SELECT Album.Title AS AlbumName,
       Artist.Name AS ArtistName
FROM Album
INNER JOIN Artist
ON Album.ArtistId = Artist.ArtistId
ORDER BY ArtistName, AlbumName;


-- 10. List all tracks with their album name,
-- genre, and media type.
-- Uses multiple INNER JOINs.

SELECT Track.Name AS TrackName,
       Album.Title AS AlbumName,
       Genre.Name AS Genre,
       MediaType.Name AS MediaType
FROM Track
INNER JOIN Album
ON Track.AlbumId = Album.AlbumId
INNER JOIN Genre
ON Track.GenreId = Genre.GenreId
INNER JOIN MediaType
ON Track.MediaTypeId = MediaType.MediaTypeId
ORDER BY AlbumName, TrackName;


-- 11. Show the total number of tracks purchased by each customer.
-- Joins Customer -> Invoice -> InvoiceLine
-- COUNT() counts the purchased tracks.

SELECT Customer.FirstName,
       Customer.LastName,
       COUNT(InvoiceLine.TrackId) AS TracksPurchased
FROM Customer
INNER JOIN Invoice
ON Customer.CustomerId = Invoice.CustomerId
INNER JOIN InvoiceLine
ON Invoice.InvoiceId = InvoiceLine.InvoiceId
GROUP BY Customer.CustomerId,
         Customer.FirstName,
         Customer.LastName
ORDER BY TracksPurchased DESC;



----------------------------------------------------
-- Assumptions
----------------------------------------------------
-- 1. The Chinook database is the standard version.
-- 2. Sales Agents are stored with the title
--    'Sales Support Agent'.
-- 3. InvoiceDate is stored in ISO format (YYYY-MM-DD HH:MM:SS).
-- 4. INNER JOIN is used because matching records are required.