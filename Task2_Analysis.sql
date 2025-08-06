--Create Employees table
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    Name VARCHAR(50),
    Department VARCHAR(50)
);

--Insert sample Employees
INSERT INTO Employees (EmployeeID, Name, Department) VALUES
(101, 'Alice', 'Sales'),
(102, 'Bob', 'Sales'),
(103, 'Carol', 'Marketing');

--Create Sales table
CREATE TABLE Sales (
    SaleID INT PRIMARY KEY,
    EmployeeID INT,
    SaleAmount DECIMAL(10,2),
    SaleDate DATE,
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID)
);

--Insert sample Sales data
INSERT INTO Sales (SaleID, EmployeeID, SaleAmount, SaleDate) VALUES
(1, 101, 500.00, '2024-01-01'),
(2, 101, 700.00, '2024-01-10'),
(3, 102, 300.00, '2024-01-15'),
(4, 103, 400.00, '2024-02-01'),
(5, 101, 600.00, '2024-02-05'),
(6, 102, 800.00, '2024-02-10');

--1.Total sales per employee
SELECT 
    Name,
    (SELECT SUM(SaleAmount) 
     FROM Sales S 
     WHERE S.EmployeeID = E.EmployeeID) AS TotalSales
FROM Employees E;

--2.Window function: Running total per employee
SELECT 
    EmployeeID,
    SaleDate,
    SaleAmount,
    SUM(SaleAmount) OVER (PARTITION BY EmployeeID ORDER BY SaleDate) AS RunningTotal
FROM Sales;

--3.Monthly sales
WITH MonthlySales AS (
    SELECT 
        EmployeeID,
        DATE_FORMAT(SaleDate, '%Y-%m') AS SaleMonth,
        SUM(SaleAmount) AS TotalMonthlySales
    FROM Sales
    GROUP BY EmployeeID, DATE_FORMAT(SaleDate, '%Y-%m')
)
SELECT 
    EmployeeID,
    SaleMonth,
    TotalMonthlySales,
    RANK() OVER (PARTITION BY SaleMonth ORDER BY TotalMonthlySales DESC) AS MonthlyRank
FROM MonthlySales;

--4.Report: Highest individual sale per employee + total sales
WITH TotalSales AS (
    SELECT EmployeeID, SUM(SaleAmount) AS TotalSales
    FROM Sales
    GROUP BY EmployeeID
),
TopSales AS (
    SELECT 
        EmployeeID,
        SaleDate,
        SaleAmount,
        RANK() OVER (PARTITION BY EmployeeID ORDER BY SaleAmount DESC) AS SaleRank
    FROM Sales
)
SELECT 
    E.Name,
    E.Department,
    T.TotalSales,
    TS.SaleDate AS TopSaleDate,
    TS.SaleAmount AS TopSaleAmount
FROM Employees E
JOIN TotalSales T ON E.EmployeeID = T.EmployeeID
JOIN TopSales TS ON E.EmployeeID = TS.EmployeeID
WHERE TS.SaleRank = 1;
