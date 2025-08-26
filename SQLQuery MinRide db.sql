
CREATE DATABASE MiniRideDB;

USE MiniRideDB;


-- Riders Table
CREATE TABLE Riders (
    RiderID INT PRIMARY KEY IDENTITY(1,1),
    RiderName VARCHAR(60) NOT NULL,
    Contact VARCHAR(20) UNIQUE
);


-- Riders
INSERT INTO Riders (RiderName, Contact) VALUES
('Ali Khan', '0300-1238567'),
('Sara Ahmed', '0301-7654321'),
('Hamza Malik', '0321-9876543');

SELECT * FROM Riders;

-- Drivers Table
CREATE TABLE Drivers (
    DriverID INT PRIMARY KEY IDENTITY(1,1),
    DriverName VARCHAR(50) NOT NULL,
    Vehicle VARCHAR(50)
);


-- Drivers
INSERT INTO Drivers (DriverName, Vehicle) VALUES
('Imran Shah', 'Honda Civic'),
('Bilal Hussain', 'Suzuki Mehran'),
('Usman Tariq', 'Toyota Corolla');

SELECT * FROM Drivers;

-- Rides Table
CREATE TABLE Rides (
    RideID INT PRIMARY KEY IDENTITY(1,1),
    RiderID INT,
    DriverID INT,
    PickupLocation VARCHAR(100),
    DropLocation VARCHAR(100),
    Fare DECIMAL(10,2),
    RideDate DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (RiderID) REFERENCES Riders(RiderID),
    FOREIGN KEY (DriverID) REFERENCES Drivers(DriverID)
);

-- Rides
INSERT INTO Rides (RiderID, DriverID, PickupLocation, DropLocation, Fare) VALUES
(1, 1, 'Model Town', 'Gulberg', 500),
(2, 2, 'Johar Town', 'DHA', 700),
(3, 3, 'Faisal Town', 'Cantt', 600),
(1, 2, 'Wapda Town', 'Airport', 800);

SELECT * FROM Rides;


 
 UPDATE Rides
SET Fare = 550
WHERE RideID = 1;

SELECT * FROM Rides;


BEGIN TRANSACTION;
DELETE FROM Rides WHERE RideID = 3;

-- Check temporary state
SELECT * FROM Rides;

-- Rollback the delete
ROLLBACK;

-- Check again (row restored)
SELECT * FROM Rides;

-- Show rides with fare greater than 600
SELECT RideID, PickupLocation, DropLocation, Fare
FROM Rides
WHERE Fare > 600;

-- Show all Riders with their Rides
SELECT R.RiderName, Ri.PickupLocation, Ri.DropLocation, Ri.Fare
FROM Riders R
LEFT JOIN Rides Ri ON R.RiderID = Ri.RiderID;

SELECT 
    Ri.RideID,
    R.RiderName,
    D.DriverName,
    Ri.PickupLocation,
    Ri.DropLocation,
    Ri.Fare
FROM Rides Ri
JOIN Riders R ON Ri.RiderID = R.RiderID
JOIN Drivers D ON Ri.DriverID = D.DriverID;
