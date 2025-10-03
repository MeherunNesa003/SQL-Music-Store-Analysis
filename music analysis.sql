CREATE DATABASE music_analysis;
USE music_analysis;
SHOW TABLES;

-- Create Artist table
CREATE TABLE Artist (
    ArtistId INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100)
);
SELECT * FROM Artist LIMIT 5;

-- Create Album table
CREATE TABLE Album (
    AlbumId INT PRIMARY KEY AUTO_INCREMENT,
    Title VARCHAR(200),
    ArtistId INT,
    FOREIGN KEY (ArtistId) REFERENCES Artist(ArtistId)
);
SELECT * FROM Album LIMIT 5;

-- Create MediaType table
CREATE TABLE MediaType (
    MediaTypeId INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100)
);
SELECT * FROM MediaType LIMIT 5;
-- Create Genre table
CREATE TABLE Genre (
    GenreId INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100)
);
SELECT * FROM Genre LIMIT 5;

-- Create Track table
CREATE TABLE Track (
    TrackId INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(200),
    AlbumId INT,
    MediaTypeId INT,
    GenreId INT,
    Composer VARCHAR(200),
    Milliseconds INT,
    Bytes INT,
    UnitPrice DECIMAL(10,2),
    FOREIGN KEY (AlbumId) REFERENCES Album(AlbumId),
    FOREIGN KEY (MediaTypeId) REFERENCES MediaType(MediaTypeId),
    FOREIGN KEY (GenreId) REFERENCES Genre(GenreId)
);
SELECT * FROM Track LIMIT 5;

-- Create Playlist table
CREATE TABLE Playlist (
    PlaylistId INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100)
);
SELECT * FROM Playlist LIMIT 5;

-- Create PlaylistTrack table (many-to-many between Playlist and Track)
CREATE TABLE PlaylistTrack (
    PlaylistId INT,
    TrackId INT,
    PRIMARY KEY (PlaylistId, TrackId),
    FOREIGN KEY (PlaylistId) REFERENCES Playlist(PlaylistId),
    FOREIGN KEY (TrackId) REFERENCES Track(TrackId)
);
SELECT * FROM PlaylistTrack LIMIT 5;


-- Create Employee table
CREATE TABLE Employee (
    EmployeeId INT PRIMARY KEY AUTO_INCREMENT,
    LastName VARCHAR(50),
    FirstName VARCHAR(50),
    Title VARCHAR(100),
    ReportsTo INT,
    BirthDate DATE,
    HireDate DATE,
    Address VARCHAR(200),
    City VARCHAR(100),
    State VARCHAR(100),
    Country VARCHAR(100),
    PostalCode VARCHAR(20),
    Phone VARCHAR(30),
    Fax VARCHAR(30),
    Email VARCHAR(100),
    FOREIGN KEY (ReportsTo) REFERENCES Employee(EmployeeId)
);
ALTER TABLE Employee ADD COLUMN Levels VARCHAR(10) AFTER ReportsTo;
ALTER TABLE Employee DROP COLUMN Levels;

SELECT * FROM Employee;

-- Create Customer table
CREATE TABLE Customer (
    CustomerId INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Company VARCHAR(100),
    Address VARCHAR(200),
    City VARCHAR(100),
    State VARCHAR(100),
    Country VARCHAR(100),
    PostalCode VARCHAR(20),
    Phone VARCHAR(30),
    Fax VARCHAR(30),
    Email VARCHAR(100),
    SupportRepId INT,
    FOREIGN KEY (SupportRepId) REFERENCES Employee(EmployeeId)
);

-- Create Invoice table
CREATE TABLE Invoice (
    InvoiceId INT PRIMARY KEY AUTO_INCREMENT,
    CustomerId INT,
    InvoiceDate DATE,
    BillingAddress VARCHAR(200),
    BillingCity VARCHAR(100),
    BillingState VARCHAR(100),
    BillingCountry VARCHAR(100),
    BillingPostalCode VARCHAR(20),
    Total DECIMAL(10,2),
    FOREIGN KEY (CustomerId) REFERENCES Customer(CustomerId)
);

-- Create InvoiceLine table
CREATE TABLE InvoiceLine (
    InvoiceLineId INT PRIMARY KEY AUTO_INCREMENT,
    InvoiceId INT,
    TrackId INT,
    UnitPrice DECIMAL(10,2),
    Quantity INT,
    FOREIGN KEY (InvoiceId) REFERENCES Invoice(InvoiceId),
    FOREIGN KEY (TrackId) REFERENCES Track(TrackId)
);

#Question Set 1 - Easy 
#1. Who is the senior most employee based on job title? 
SELECT * FROM Employee
ORDER BY Levels DESC LIMIT 1;
 
#2. Which countries have the most Invoices? 
SELECT COUNT(*) AS c_count, BillingCountry FROM Invoice
GROUP BY BillingCountry
ORDER BY c_count DESC;

#3. What are top 3 values of total invoice? 
SELECT Total FROM Invoice
ORDER BY Total DESC LIMIT 3;

#4. Which city has the best customers? We would like to throw a promotional Music Festival in the city we made the most money. Write a query that returns one city that has the highest sum of invoice totals. Return both the city name & sum of all invoice totals 
SELECT SUM(Total) AS TotalInvoice, BillingCity FROM Invoice
GROUP BY BillingCity
ORDER BY TotalInvoice DESC LIMIT 1;

#5. Who is the best customer? The customer who has spent the most money will be declared the best customer. Write a query that returns the person who has spent the most money
SELECT c.CustomerId ,c.FirstName, c.LastName ,SUM(i.Total) AS Total
FROM Customer c
JOIN Invoice i
ON c.CustomerId = i.CustomerId
GROUP BY c.CustomerId
ORDER BY Total DESC LIMIT 1;

#Question Set 2 – Moderate 
#1. Write query to return the email, first name, last name, & Genre of all Rock Music listeners. Return your list ordered alphabetically by email starting with A .
SELECT DISTINCT c.Email, c.FirstName, c.LastName
FROM Customer c
JOIN Invoice i ON c.CustomerId = i.CustomerId
JOIN InvoiceLine l ON i.InvoiceId = l.InvoiceId
WHERE TrackId IN(
        SELECT TrackId FROM Track t
        JOIN Genre g ON t.GenreId = g.GenreId
        WHERE g.Name LIKE 'Rock'
        )
ORDER BY Email;
#2. Let's invite the artists who have written the most rock music in our dataset. Write a query that returns the Artist name and total track count of the top 10 rock bands .
SELECT ar.ArtistId, ar.Name, COUNT(t.TrackId) AS numberofsongs
FROM Track t
JOIN Album a ON t.AlbumId = a.AlbumId
JOIN Artist ar ON a.ArtistId = ar.ArtistId
JOIN Genre g ON t.GenreId = g.GenreId
WHERE g.Name LIKE 'Rock'
GROUP BY ar.ArtistId
ORDER BY numberofsongs DESC
LIMIT 10;

#3. Return all the track names that have a song length longer than the average song length. Return the Name and Milliseconds for each track. Order by the song length with the longest songs listed first 
SELECT Name, Milliseconds
FROM Track 
WHERE Milliseconds > (
     SELECT AVG(Milliseconds)
     FROM Track)
ORDER BY Milliseconds DESC;

#Question Set 3 – Advance 
#1. Find how much amount spent by each customer on artists? Write a query to return customer name, artist name and total spent
WITH BestSellingArtist AS(
   SELECT ar.ArtistId, ar.Name, SUM(il.UnitPrice* il.Quantity) AS TotalSales
   FROM InvoiceLine il
   JOIN Track t ON il.TrackId = t.TrackId
   JOIN Album a ON t.AlbumId = a.AlbumId
   JOIN Artist ar ON a.ArtistId = ar.ArtistId
   GROUP BY 1 
   ORDER BY 3 DESC LIMIT 1
) 
SELECT c.CustomerId, c.FirstName, c.LastName, bsa.Name AS Artist_name,
SUM(il.UnitPrice*il.Quantity) AS TotalSales
FROM Invoice i 
JOIN Customer c ON i.CustomerId = c.CustomerId
JOIN InvoiceLine il ON i.InvoiceId = il.InvoiceId
JOIN Track t ON il.TrackId = t.TrackId
JOIN Album a ON t.AlbumId = a.AlbumId
JOIN BestSellingArtist bsa ON a.ArtistId = bsa.ArtistId
GROUP BY 1,2,3,4
ORDER BY 5 DESC;

#2. We want to find out the most popular music Genre for each country. We determine the most popular genre as the genre with the highest amount of purchases. Write a query that returns each country along with the top Genre. For countries where the maximum number of purchases is shared return all Genres 

WITH PopularGenre AS 
(
    SELECT COUNT(il.Quantity) AS Purchases, c.Country, g.Name, g.GenreId, 
	ROW_NUMBER() OVER(PARTITION BY c.Country ORDER BY COUNT(il.Quantity) DESC) AS RowNo 
    FROM InvoiceLine il
	JOIN Invoice i ON i.InvoiceId= il.InvoiceId
	JOIN Customer c ON c.CustomerId = i.CustomerId
	JOIN Track t ON t.TrackId = il.TrackId
	JOIN Genre g ON g.GenreId = t.GenreId
	GROUP BY 2,3,4
	ORDER BY 2 ASC, 1 DESC
)
SELECT * FROM PopularGenre WHERE RowNo <= 1;


#3. Write a query that determines the customer that has spent the most on music for each country. Write a query that returns the country along with the top customer and how much they spent. For countries where the top amount spent is shared, provide all customers who spent this amount 

WITH Customter_with_country AS (
		SELECT c.CustomerId, c.FirstName, c.LastName, i.BillingCountry, SUM(i.total) AS total_spending,
	    ROW_NUMBER() OVER(PARTITION BY BillingCountry ORDER BY SUM(Total) DESC) AS RowNo 
		FROM Invoice i
		JOIN Customer c ON c.CustomerId = i.CustomerId
		GROUP BY 1,2,3,4
		ORDER BY 4 ASC,5 DESC)
SELECT * FROM Customter_with_country WHERE RowNo <= 1;

