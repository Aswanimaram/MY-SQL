use it_company;

-- create new table
create table employee2(
Id int auto_increment,
Name Varchar(40) Not null,
Gender enum('Female','Male') Not null,
dept varchar(20) Not null,
salary int unsigned Not null,
primary key (Id)
);

-- adding new column
ALTER TABLE employee2 ADD Age tinyint NOT NULL;

-- description of table
DESCRIBE employee2;
-- insering records
INSERT INTO employee2(Name, Age, Gender, dept, salary)
values("Ashu",22,"Female","IT",50000),
("Aswini",21,"Female","IT",50000),
("Anusha",22,"Female","HR",30000),
("bindhu",22,"Female","IT",50000),
("Hima",22,"Female","HR",50000),
("Hima Bindhu",22,"Female","HR",50000),
("Ashwin",23,"Male","sales",45000),
("sravani",25,"Female","IT",50000),
("sravanthi",23,"Female","sales",50000);

-- select the name and dept from employee2 table
-- select only IT dept records
select ID,name, salary from employee2
WHERE dept = "IT";
-- select IT dept and sales dept records
select * from employee2
where dept="IT" OR "sales";
-- update salary whoes id is 5
update employee2 SET salary = 50000
where id=5;
select * from employee2
-- select records whoes salary more than 30000


