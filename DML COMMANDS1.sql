use it_company;

select * from employee2 ;
-- creating new table from an existing table
-- syntax;
-- select 
CREATE TABLE Employee2_backup AS
SELECT * FROM employee2;


-- select the emplotyee2_backup table
select * from employee2_backup;

-- creating new table using an existing table and selecting only particular column
CREATE TABLE emp_ids AS
SELECT Id,Dept from employee2;


-- checking the newly created table records
select * from emp_ids;
describe employee2_backup;
describe employee2;

-- creating new table and selecting some records from an exsting table
CREATE TABLE IT_employees AS
select * from employee2
WHERE DEPT="IT";

select * from it_employees;

-- copy the structure of table
create table employee2_structure
select * from employee2
where 1=0;

-- checking the structure 
select * from employee2_structure;

-- approch 2 for copying the structure of table
create table employee2_structure1
select * from employee2;

-- to delete all records from table
truncate table employee2_structure1;
select count(*) from employee2_structure1;

-- computed column- A column value which is derived from exsted column values
CREATE TABLE orders(
id int auto_increment,
price int unsigned not null,
quantity int unsigned not null,
total_price int generated always as (price * quantity) stored,
primary key(id)
);

-- inserting values for price and quantity 
INSERT INTO orders(Price, quantity)
Values(10,2),(20,3),(19,6);
-- select records in orders table
select * from orders;

-- adding new column to orders table
ALTER TABLE orders 
add sum_to_numbers int generated always as (price + quantity) stored;



