CREATE DATABASE IF NOT EXISTS EmployeeDB;
USE EmployeeDB;
CREATE TABLE IF NOT EXISTS Departments(
Department_ID INT,
Department_Name VARCHAR(100)
);
CREATE TABLE IF NOT EXISTS Location(
Location_ID INT,
Location VARCHAR(30));
CREATE TABLE IF NOT EXISTS Employees(
Employee_ID INT,
Employee_Name VARCHAR(50),
Gender ENUM('M','F'),
Age INT,
Hire_Date Date,
Designation VARCHAR(100),
Department_ID INT,
Location_ID INT,
Salary DECIMAL(10,2));

 -- ALTER TABLE - ADD 
 ALTER TABLE Employees
 ADD COLUMN Email VARCHAR(30);

-- ALTER TABLE - MODIFY
ALTER TABLE Employees 
MODIFY Designation VARCHAR(200);

-- ALTER TABLE - DROP
ALTER TABLE Employees
DROP COLUMN Age;

-- ALTER TABLE - RENAME
ALTER TABLE Employees
RENAME COLUMN Hire_Date TO Date_of_Joining; 

-- RENAME TABLE - RENAME
RENAME TABLE Departments TO Departments_Info;
RENAME TABLE Location TO Locations;

-- TRUNCATE TABLE - TRUNCATE
TRUNCATE TABLE Employees;

-- DROP TABLE AND DATABASE - DROP
DROP TABLE Employees;
DROP DATABASE EmployeeDB;

--  CREATE ALL TABLES WITH CONSTRAINTS -

CREATE DATABASE IF NOT EXISTS EmployeeDB;
USE EmployeeDB;
CREATE TABLE IF NOT EXISTS Departments(
Department_ID INT PRIMARY KEY,
Department_Name VARCHAR(100) unique
);

CREATE TABLE IF NOT EXISTS Location(
Location_ID INT auto_increment PRIMARY KEY,
Location VARCHAR(30) unique
);

CREATE TABLE IF NOT EXISTS Employees(
Employee_ID INT auto_increment Primary key,
Employee_Name VARCHAR(50) NOT NULL,
Gender ENUM('M','F') NOT NULL,
Age INT CHECK (Age>= 18),
Hire_Date Date NOT NULL DEFAULT (CURRENT_DATE),
Designation VARCHAR(100),
Department_ID INT,
Location_ID INT,
Salary DECIMAL(10,2),
FOREIGN KEY (Department_ID) REFERENCES Departments(Department_ID),
FOREIGN KEY (Location_ID) REFERENCES Location(Location_ID)
);

ALTER TABLE Departments
ADD Constraint DepartmentNAME UNIQUE (Department_Name);

ALTER TABLE Location
ADD Constraint Location UNIQUE (Location);


























