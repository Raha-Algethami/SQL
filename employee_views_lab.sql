-- 1. Create and Populate Tables
-- Create Gender lookup table
CREATE TABLE Gender (
    Id   INT          PRIMARY KEY,
    Name VARCHAR (50)
);

-- Insert gender categories
INSERT  INTO Gender
VALUES (1, 'Male');

INSERT  INTO Gender
VALUES (2, 'Female');

INSERT  INTO Gender
VALUES (3, 'Unknown');

-- Create Employee table
CREATE TABLE Employee (
    Id         INT          PRIMARY KEY,
    Name       VARCHAR (50),
    GenderId   INT         ,
    Salary     INT         ,
    Department VARCHAR (50)
);

-- Insert sample employee records
INSERT  INTO Employee
VALUES (1, 'Pranaya', 1, 20000, 'IT'),
       (2, 'Priyanka', 2, 30000, 'HR'),
       (3, 'Anurag', 1, 40000, 'IT'),
       (4, 'Preety', 2, 25000, 'HR'),
       (5, 'Sambit', 3, 35000, 'INFRA'),
       (6, 'Hina', 2, 45000, 'HR');


GO
-- 2. Create and Query Views
-- View containing all columns from Employee
CREATE VIEW vwEmployee
AS
SELECT *
FROM   Employee;


GO
SELECT *
FROM   vwEmployee;


GO
-- View containing selected columns (excluding Salary)
CREATE VIEW vwEmployee1
AS
SELECT Id,
       Name,
       GenderId,
       Department
FROM   Employee;


GO
-- 3. Modify Data Through a View (DML Operations)
-- Insert a new employee through the view
INSERT  INTO vwEmployee
VALUES (7, 'Smith', 1, 42000, 'IT');

SELECT *
FROM   Employee;

-- Update the inserted employee's name and salary through the view
UPDATE vwEmployee
SET    Name   = 'Taylor',
       Salary = 50000
WHERE  Id = 7;

SELECT *
FROM   Employee;

-- Delete the employee through the view
DELETE vwEmployee
WHERE  Id = 7;

SELECT *
FROM   Employee;

-- 4. Drop and Alter Views
-- Remove vwEmployee view
DROP VIEW vwEmployee;


GO
-- Modify vwEmployee1 to remove the GenderId column
ALTER VIEW vwEmployee1
AS
SELECT Id,
       Name,
       Department
FROM   Employee;


GO
-- 5. Joined View and Aggregation
-- Create a view joining Employee and Gender tables
CREATE VIEW vw1
AS
SELECT Employee.Name,
       Gender.Name AS Gender,
       Employee.Salary,
       Employee.Department
FROM   Employee
       INNER JOIN
       Gender
       ON Gender.Id = Employee.GenderId;


GO
-- Find the highest salary from the joined view
SELECT MAX(Salary) AS MaxSalary
FROM   vw1;