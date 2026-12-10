
---- Create Database
--CREATE DATABASE CustomerOrderDB;
--GO

---- Select Database
--USE CustomerOrderDB;
--GO

---- Create Customers Table
--CREATE TABLE Customers
--(
--    CustomerID INT PRIMARY KEY,
--    CustomerName VARCHAR(50),
--    City VARCHAR(50)
--);

---- Create Orders Table
--CREATE TABLE Orders
--(
--    OrderID INT PRIMARY KEY,
--    CustomerID INT,
--    OrderDate DATE,
--    Amount DECIMAL(10,2),

--    FOREIGN KEY (CustomerID)
--    REFERENCES Customers(CustomerID)
--);

-- Insert Customers
--INSERT INTO Customers
--(CustomerID, CustomerName, City)
--VALUES3333
--(1, 'Arjun', 'Salem'),
--(2, 'Priya', 'Erode'),
--(3, 'Karthik', 'Salem'),
--(4, 'Divya', 'Rasipuram');

---- Insert Orders
--INSERT INTO Orders
--(OrderID, CustomerID, OrderDate, Amount)
--VALUES
--(101, 1, '2026-11-10', 2500.00),
--(102, 1, '2026-11-15', 1200.00),
--(103, 2, '2026-11-18', 4500.00),
--(104, 4, '2026-12-01', 800.00);


USE CustomerOrderDB;
GO

-- TASK 1: Active Orders (INNER JOIN)

SELECT
    O.OrderID,
    C.CustomerName,
    C.City,
    O.Amount
FROM Customers C
INNER JOIN Orders O
ON C.CustomerID = O.CustomerID;


-- TASK 2: Inactive Customers (LEFT JOIN)

SELECT
    C.CustomerID,
    C.CustomerName,
    C.City
FROM Customers C
LEFT JOIN Orders O
ON C.CustomerID = O.CustomerID
WHERE O.OrderID IS NULL;


-- TASK 3: Customer Spending Summary

SELECT
    C.CustomerName,
    COUNT(O.OrderID) AS TotalOrders,
    COALESCE(SUM(O.Amount), 0) AS TotalAmountSpent
FROM Customers C
LEFT JOIN Orders O
ON C.CustomerID = O.CustomerID
GROUP BY
    C.CustomerID,
    C.CustomerName;
