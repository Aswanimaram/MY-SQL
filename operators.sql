-- create new database
create database University;
-- selecting database
use University;
drop table if exists ece_students;
-- create new table
CREATE TABLE ece_students (
    std_id INT AUTO_INCREMENT,
    Name VARCHAR(50) UNIQUE,
    s1_marks TINYINT NOT NULL CHECK (s1_marks < 101),
    s2_marks TINYINT NOT NULL CHECK (s2_marks < 101),
    s3_marks TINYINT NOT NULL,
    Age TINYINT UNSIGNED,
    PRIMARY KEY (std_id)
);
select * from ece_students;
-- inserting some dummy records
insert into ece_students(name, age, s1_marks, s2_marks, s3_marks)
values("Ashu",18,80,90,95),
("Aswini",19,90,86,97),
("Hima",19,90,95,88),
("Bindhu",20,80,98,80),
("sravani",19,70,89,86);

-- add 5 marks to sub1 for each student
-- variable defination
set @bouns_marks = 5;
-- tutn off the safe update mode
SET SQL_SAFE_UPDATES = 0;
UPDATE ece_students set s1_marks = s1_marks + @bouns_marks;

-- select all records
select * from ece_students;
-- updateing s1_marks again
UPDATE ece_students set s1_marks = s1_marks + @bouns_marks;

-- add constraints
ALTER TABLE ece_students modify s3_marks tinyint check(s3_marks < 101);
 -- computed column percentage
 ALTER TABLE ece_students add percentage float(4,2) generated always as (((s1_marks + s2_marks + s3_marks)/300) * 100);
 
 -- select all records
 select * from ece_students;
 
 
  -- Relational operators
  -- 1. Find all records where student age is 19
  select * from ece_students where age = 19;
  -- 2.find all records where s1_marks morethan 75 marks
    select * from ece_students where s1_marks > 75;
  -- 3.find all records where percentage lesserthan 70
  select * from ece_students where percentage < 70;
  -- 4.find all records where percentage morethan or equal to 65
  select * from ece_students where percentage >= 65;
  -- 5.find all records where percentage lesserthan or equal to 70
  select * from ece_students where percentage <= 70;
  -- 6.find all records where age not equal to 19
  select * from ece_students where age != 19;
  
  select * from ece_students
  where not age = 19;
  
  
-- Logical operators : AND, OR, NOT
-- 1.select return all records both s1_marks and s2_marks are morethan 75
			-- sort by s1_marks in decending order
select * from ece_students where s1_marks > 75 AND s2_marks > 75
order by s1_marks desc;
-- 2.select records either s3_marks lesserthan 75 or percentage morethan 75
			-- sort by name in ascending order
select * from ece_students where s3_marks < 75 and percentage > 75
order by name;

-- Bitwise operators : &, |, ^, <<, >>, ~
select 11 & 1 as Bitwise_AND, 
		10 | 1 as Bitwise_OR,
        10 ^ 1 as Bitwise_XOR,
        10 << 2 as leftshift,
        10 >> 2 as rightshift,
        cast(~10 as signed) as Bitwise2s_com;
        
-- string operators : LIKE, NOT LIKE, RLIKE
-- '%' - it selects zero or more character
-- '_' - it selects exceatly one character

select * from ece_students;

-- return all records where name starts with 'A'
select * from ece_students where name LIKE 'A%';

-- return all records where name ends with 'i'
select * from ece_students where name LIKE '%i';

-- return all records where name ends with 'i' and length is 6
select * from ece_students where name LIKE '_____i';

-- return all records where name second character is 's'
select * from ece_students where name LIKE '_s%';

-- return all records if name contains 'i'
select * from ece_students where name LIKE '%i%';


select * from ece_students where name RLIKE '[R]';

-- return records if name starts with 'A' and ends 'u'
select * from ece_students where name RLIKE '^A[a-z]+u$';
-- return records if name ends with 'i'
select * from ece_students where name RLIKE '[i$]';
-- return records if name length is 4
select * from ece_students where name RLIKE '^[a-z]{4}$';
-- return records if name length is 4-6 and starts with 'A'
select * from ece_students where name RLIKE '^A[a-z]{3,5}$';
-- retrun records if name not starts with 's'
select * from ece_students where name RLIKE '^[^S]';

-- return if name contains either A or i
select * from ece_students where name RLIKE '[ai]';




