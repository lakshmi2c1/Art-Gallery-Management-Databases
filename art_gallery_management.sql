CREATE DATABASE ArtGalleryDB;
USE ArtGalleryDB;

CREATE TABLE Artists (
    ArtistID INT PRIMARY KEY,
    ArtistName VARCHAR(100),
    BirthPlace VARCHAR(100),
    Age INT,
    Style VARCHAR(100)
);

CREATE TABLE Artworks (
    ArtworkID INT PRIMARY KEY,
    Title VARCHAR(100),
    Category VARCHAR(50),
    YearCreated INT,
    Price DECIMAL(10,2),
    ArtistID INT,
    FOREIGN KEY (ArtistID) REFERENCES Artists(ArtistID)
);

INSERT INTO Artists VALUES
(1,'Raja Ravi Varma','Kerala',58,'Realism'),
(2,'M F Husain','Maharashtra',95,'Modern Art');

INSERT INTO Artworks VALUES
(101,'Lady with Lamp','Portrait',1890,50000,1),
(102,'Horse Series','Modern',2000,75000,2);

-- View all artists
SELECT * FROM Artists;

-- View all artworks
SELECT * FROM Artworks;

-- Report
CREATE VIEW ArtworkReport AS
SELECT A.ArtistName, AW.Title, AW.Category, AW.Price
FROM Artists A
JOIN Artworks AW
ON A.ArtistID = AW.ArtistID;

SELECT * FROM ArtworkReport;

-- Update
UPDATE Artworks
SET Price = 80000
WHERE ArtworkID = 102;

-- Delete
DELETE FROM Artworks
WHERE ArtworkID = 101;