-- creating new database
-- syntax: CREATE DATABASE database_name;
CREATE DATABASE IT_Company;


-- Creates the new database if database not exists
CREATE DATABASE IF NOT EXISTS IT_Company;

CREATE DATABASE IF NOT EXISTS NON_IT_Company;

-- use database syntax: USE Database_name
USE IT_Company


-- Creating new table 
-- syntax: CREATE TABLE Tablename(col_name1 datatype, col_name2 datatype);
CREATE TABLE employees(
emp_id INT,
Name CHAR(30),
Age INT
);

SELECT * FROM employees;
-- it describe the table struxture
DESCRIBE employees;

-- Add new column to an existing table
-- Syntax: ALTER TABLE Table_name ADD COLUMN Col_name datatype;
 ALTER TABLE employees ADD COLUMN salary int;
 DESCRIBE employees;
 
ALTER TABLE employees ADD salary2 int;

-- Droping the column from an existing table
-- Syntax: ALTER TABLE table_name DROP COLUMN col_name;
ALTER TABLE employees DROP COLUMN salary2;

-- Renaming the table name
-- syntax: RENAME TABLE old_table_name TO new_table_name;
RENAME TABLE Employees TO Employees_info;

-- Renaming the column name in the table
-- syntax: ALTER TABLE Table_name RENAME TABLE old_table_name TO new_table_name;
ALTER TABLE Employees_info
RENAME COLUMN NAME TO EMP_NAME;

 DESCRIBE employees_info;
 
 -- Modify the column datatype
 -- Syntax: ALTER TABLE table_name MODIFY col_name New_datatype;
ALTER TABLE employees_info MODIFY EMP_NAME VARCHAR(50);


-- Drop the datatype if exists
DROP DATABASE IF EXISTS non_it_compant; 

 
 