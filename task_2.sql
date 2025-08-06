--Sales Table
CREATE TABLE Sales (
    SaleID INT,
    EmployeeID INT,
    SaleAmount DECIMAL(10,2),
    SaleDate DATE
);

INSERT INTO Sales VALUES
(1, 101, 500, '2024-01-01'),
(2, 101, 700, '2024-01-10'),
(3, 102, 300, '2024-01-15'),
(4, 103, 400, '2024-02-01'),
(5, 101, 600, '2024-02-05'),
(6, 102, 800, '2024-02-10');

--Employees Table
CREATE TABLE Employees (
    EmployeeID INT,
    Name VARCHAR(50),
    Department VARCHAR(50)
);

INSERT INTO Employees VALUES
(101, 'Ram', 'Sales'),
(102, 'Advith', 'Sales'),
(103, 'Puneet', 'Marketing');
