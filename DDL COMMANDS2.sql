USE it_company;

-- creating a new table
CREATE TABLE employee(
emp_id int AUTO_INCREMENT,
Name VARCHAR(40) NOT NULL,
Age TINYINT,
Department VARCHAR(20),
salary INT UNSIGNED NOT NULL, -- column level constraints
Gender ENUM("Male","Female","Other"),
Location VARCHAR(25) NOT NULL DEFAULT "INDIA",
PRIMARY KEY(emp_id), -- Table level constraints
CHECK(Age > 18) -- Table level constraints
);

-- DESCRIPITION OF TABLE
desc employee;

-- insert rows into a table
INSERT INTO employee(Name,Age,Department,Salary,Gender,Location)
Values("Ashu",22,"IT",45000,"Female","USA"),
("Bindhu",23,"DEPARTMENT",450000,"Female",default),
("Jivaa",25,"HR",45000,"Female",default);

select * from employee;

-- insert rows into a table
INSERT INTO employee(Name,Age,Department,Salary,Gender,Location)
Values(NULL,22,"IT",45000,"Female","USA");

-- inserting department as NULL
INSERT INTO employee(Name,Age,Department,Salary,Gender,Location)
Values("Aswini",22,"IT",50000,"Female","INDIA");

-- inserting record salary as negative values
INSERT INTO employee(Name,Age,Department,Salary,Gender,Location)
vALUES("Hima",22,"IT",50000,"Female","INDIA");

