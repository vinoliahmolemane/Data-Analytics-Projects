-- Activity 1
-- Create the SuperMart database
CREATE DATABASE SuperMart_Db;

-- Make SuperMart_Db the active database
USE SuperMart_Db;

-- Create the Customers table
CREATE TABLE Customers
(
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Country VARCHAR(50) NOT NULL,
    City VARCHAR(50) NOT NULL,
    Phone VARCHAR(20) NULL,
    Email VARCHAR(100) NOT NULL
);

-- Create the Orders table
CREATE TABLE Orders
(
    OrderID INT PRIMARY KEY,
    CustomerID INT NOT NULL,
    OrderDate DATE NOT NULL,
    StatusCode CHAR(1) NOT NULL,
    TotalAmount DECIMAL(10,2) NOT NULL,

    --Foreign keys Between custormers and orders
    CONSTRAINT FK_Orders_Customers
    FOREIGN KEY (CustomerID)
    REFERENCES Customers(CustomerID)
);

--Activity 2
--Populate with sample Customers data

INSERT INTO Customers
(CustomerID, FirstName, LastName, Country, City, Phone, Email)
VALUES
(1,'Unity','Montjane','South Africa','Johannesburg','0823456789','unity@email.com'),
(2,'Les','Mophthing','South Africa','Pretoria',NULL,'Les@email.com'),
(3,'Elliot','Mosweu','South Africa','Cape Town','0834567890','elliot@email.com'),
(4,'Vini','Junior','Botswana','Gaborone','0711122233','vini@email.com'),
(5,'Ati','Galashe','Namibia','Windhoek',NULL,'Ati@email.com'),
(6,'Emilly','Mokoena','South Africa','Johannesburg','0729988776','emilly@email.com'),
(7,'Nkosi','Nene','Zimbabwe','Harare','0771234567','nkosi@email.com');

-- Populate with sample orders data
INSERT INTO Orders
(OrderID, CustomerID, OrderDate, StatusCode, TotalAmount)
VALUES
(1001,1,'2026-01-05','D',2500.00),
(1002,2,'2026-01-20','P',1800.00),
(1003,3,'2026-02-14','D',950.00),
(1004,4,'2026-03-10','C',450.00),
(1005,1,'2026-04-01','D',3200.00),
(1006,2,'2026-05-18','P',760.00),
(1007,6,'2026-06-25','D',4100.00),
(1008,3,'2026-08-09','P',1350.00),
(1009,4,'2026-10-11','D',5400.00),
(1010,1,'2026-12-15','C',600.00);

-- Activity 3
-- Customer Contact Report 
--Customer ID,Customer's full name by concatenating FirstName and LastName into a column named,Customer Name,Country,City,Phone number,
--replacing any NULL values with 'No Phone Number' using the COALESCE() function
SELECT
    CustomerID,
    FirstName + ' ' + LastName AS CustomerName,
    Country,
    City,
    COALESCE(Phone, 'No Phone Number') AS PhoneNumber
FROM Customers;

-- Activity 4A
-- The Marketing Manager wants to identify customers from Southern Africa.Write a single T-SQL query that displays all customers who are from
--Gauteng(i.e. Joburg and Pretoria) using the IN operator. Display only the customer's full name, email, and city. 

SELECT
    FirstName + ' ' + LastName AS CustomerName,
    Email,
    City
FROM Customers
WHERE City IN ('Johannesburg', 'Pretoria');

-- Activity 4B
-- The Sales Manager needs a report of orders placed during the first quarter of 2026.Write a T-SQL query that displays all orders placed between 1 January 2026 and
-- 31 March 2026 using the BETWEEN operator. Display the Order ID, Customer ID,Order Date, Status, and Total Amount. 
SELECT
    OrderID,
    CustomerID,
    OrderDate,
    StatusCode,
    TotalAmount
FROM Orders
WHERE OrderDate
BETWEEN '2026-01-01'
AND '2026-03-31';

-- Activity 5 - INNER JOIN
--The Sales Manager wants a report of customers who have placed orders. Write a T-SQL query that displays the 
--following information using an INNER JOIN:Customer Name, Order ID ,Order Date ,Total Amount

SELECT
    C.FirstName + ' ' + C.LastName AS CustomerName,
    O.OrderID,
    O.OrderDate,
    O.TotalAmount
FROM Customers AS C
INNER JOIN Orders AS O
ON C.CustomerID = O.CustomerID;

-- Activity 5 - LEFT JOIN
-- The Customer Relations department wants to identify customers who have not yet placed an order.
--Write a T-SQL query that displays all customers, including those who have not placed any orders, 
--using a LEFT JOIN. Display: Customer Name,Order ID,Order Date Total Amount Display all customers, including those without orders

SELECT
    C.FirstName + ' ' + C.LastName AS CustomerName,
    O.OrderID,
    O.OrderDate,
    O.TotalAmount
FROM Customers AS C
LEFT JOIN Orders AS O
ON C.CustomerID = O.CustomerID;

-- Activity 5 - LEFT JOIN
-- The Customer Relations department wants to identify customers who have not yet placed an order.
--Write a T-SQL query that displays all customers, including those who have not placed any orders, using a LEFT JOIN. Display:
--Customer Name,Order ID,Order Date,Total Amount
SELECT
    C.FirstName + ' ' + C.LastName AS CustomerName,
    O.OrderID,
    O.OrderDate,
    O.TotalAmount
FROM Customers AS C
LEFT JOIN Orders AS O
ON C.CustomerID = O.CustomerID;

-- Activity 5 - RIGHT JOIN
-- The Operations Manager wants to review every order in the system, including orders that may not have matching customer records.
-- Write a T-SQL query using a RIGHT JOIN that displays:Customer Name,Order ID,Order Date,Total Amount

SELECT
    C.FirstName + ' ' + C.LastName AS CustomerName,
    O.OrderID,
    O.OrderDate,
    O.TotalAmount
FROM Customers AS C
RIGHT JOIN Orders AS O
ON C.CustomerID = O.CustomerID;

--Activity 5 - FULL JOIN
--The Database Administrator is performing a data integrity audit.
--Write a T-SQL query using a FULL JOIN that displays:Customer Name,Order ID,Order Date,Total Amount

SELECT
    C.FirstName + ' ' + C.LastName AS CustomerName,
    O.OrderID,
    O.OrderDate,
    O.TotalAmount
FROM Customers AS C
FULL JOIN Orders AS O
ON C.CustomerID = O.CustomerID;

-- Activity 6 - Task 1
-- The Customer Relations Manager requires a customer directory. Write a T-SQL query that displays the following information for all customers:
--Customer Name in UPPERCASE,Country,The length of the customer's first name,Sort the results alphabetically by the customer's first name in ascending order
SELECT
    UPPER(FirstName + ' ' + LastName) AS CustomerName,
    Country,
    LEN(FirstName) AS FirstNameLength
FROM Customers
ORDER BY FirstName ASC;

-- Activity 6 - Task 2
-- The Sales Manager wants to analyse customer distribution across different countries.
-- Write a T-SQL query that displays:Country,Total number of customers in each country
-- Sort the results by the number of customers in descending order
SELECT
    Country,
    COUNT(CustomerID) AS TotalCustomers
FROM Customers
GROUP BY Country
ORDER BY TotalCustomers DESC;

-- Activity 6 - Task 3
-- The Finance department requires an order summary report.Write a single T-SQL query that displays:
--The total number of orders,The average order amount,The highest order amount,The lowest order amount 
SELECT
    COUNT(OrderID) AS TotalOrders,
    AVG(TotalAmount) AS AverageOrderAmount,
    MAX(TotalAmount) AS HighestOrder,
    MIN(TotalAmount) AS LowestOrder
FROM Orders;

-- Activity 6 - Task 4
-- The Operations Manager wants to review order activity.Write a T-SQL query that displays:Order ID,Order Date,Order Year,Order Month
--Number of days since the order was placed.Also, sort the results from the highest order amount to the lowest
SELECT
    OrderID,
    OrderDate,
    YEAR(OrderDate) AS OrderYear,
    MONTH(OrderDate) AS OrderMonth,
    DATEDIFF(DAY, OrderDate, GETDATE()) AS DaysSinceOrder
FROM Orders
ORDER BY TotalAmount DESC;

-- Activity 7 - Section A
-- The Sales Manager wants to analyse customer purchasing activity. Write two T-SQL queries that display
--the names of customers who have placed at least one,order using a subquery.Display the following columns:
--Customer ID,Customer Name,Country 
SELECT
    CustomerID,
    FirstName + ' ' + LastName AS CustomerName,
    Country
FROM Customers
WHERE CustomerID IN
(
    SELECT CustomerID
    FROM Orders
);

--Activity 7
--Section B.1
-- Management requires a reusable report showing customer order activity.Complete the following tasks:
-- Create a View named CustomerOrders that displays:Customer Name,Order Date,Total Amount 

CREATE VIEW CustomerOrders AS
SELECT
    C.FirstName + ' ' + C.LastName AS CustomerName,
    O.OrderDate,
    O.TotalAmount
FROM Customers C
INNER JOIN Orders O
ON C.CustomerID = O.CustomerID;

--Activity 7
--Section B.2
-- Create a Common Table Expression (CTE) that calculates the total number of orders
--placed by each customer and displays:Customer Name ,Number of Orders
WITH CustomerOrderCount AS
(
    SELECT
        CustomerID,
        COUNT(OrderID) AS NumberOfOrders
    FROM Orders
    GROUP BY CustomerID
)
SELECT
    C.FirstName + ' ' + C.LastName AS CustomerName,
    CO.NumberOfOrders
FROM Customers C
INNER JOIN CustomerOrderCount CO
ON C.CustomerID = CO.CustomerID;

-- Activity 7 Section C
--The Customer Service department frequently needs to retrieve all orders placed by a specific customer without repeatedly writing the same query.
--Create a stored procedure named GetCustomerOrders that accepts a CustomerID as an input parameter and returns the following information for that customer:
-- Order ID,Order Date,Order Status,Total Amount
--After creating the stored procedure, execute it for CustomerID = 1 to demonstrate that it works correctly.
CREATE PROCEDURE GetCustomerOrders
    @CustomerID INT
AS
BEGIN
    SELECT
        OrderID,
        OrderDate,
        StatusCode,
        TotalAmount
    FROM Orders
    WHERE CustomerID = @CustomerID;
END;

EXEC GetCustomerOrders @CustomerID = 1;

















































