USE DQL_DATASETS;

SELECT * FROM EMPLOYEES;


-- 1.select empu_ID first_name and lats_name as full_name
select EMPLOYEE_ID, concat(FIRST_NAME,' ',LAST_NAME) as full_name from EMPLOYEES ;

-- 2. return all records full name as first_name first character followed
						-- by '. ' and lastname
SELECT EMPLOYEE_ID ,CONCAT(LEFT(FIRST_NAME,1),'. ' ,LAST_NAME) AS FULLNAME FROM EMPLOYEES;


-- 3.remove the '.' in mobile mobile number
SELECT EMPLOYEE_ID ,CONCAT(LEFT(FIRST_NAME,1),' ' ,LAST_NAME) AS FULLNAME, 
REPLACE(PHONE_NUMBER,'.','')AS MOBILE_NUMBER FROM EMPLOYEES;


-- 4.return all records email ID follows as first character in firstname
				-- and lastname sort by fullname
SELECT EMPLOYEE_ID ,CONCAT(LEFT(FIRST_NAME,1),LAST_NAME) AS FULLNAME,EMAIL FROM EMPLOYEES
WHERE CONCAT(LEFT(FIRST_NAME,1),LAST_NAME) = EMAIL;

-- 5.return all records EMPID, fullname,EMAILID as EMAIL@gmail.com
SELECT EMPLOYEE_ID, CONCAT(FIRST_NAME, ' ',LAST_NAME) AS FULLNAME,
CONCAT(EMAIL, 'gmail.com') as EMAILID FROM EMPLOYEES;
-- 6.return top 5 records as per salary
SELECT * FROM EMPLOYEES
ORDER BY SALARY DESC
LIMIT 5;
-- 7.return all records if length of fullname is morethan 15 characters
SELECT EMPLOYEE_ID ,CONCAT(FIRST_NAME," ",LAST_NAME) AS FULLNAME,EMAIL FROM EMPLOYEE
WHERE CHAR_LENGTH(CONCAT(LEFT(FIRST_NAME,1),LAST_NAME)) > 15;


-- 8.return all records EMPID,
			-- email as (EMAIL + first 3 characters in mobile+ @gmail.com)
            -- for department ID are in 10,20,50,90
            -- SORT BY EMAIL ID
SELECT EMPLOYEE_ID,CONCAT(FIRST_NAME,' ',LAST_NAME) AS FULLNAME,
CONCAT(EMAIL,LEFT(PHONE_NUMBER, 3),'gmail.com') AS EMAIL FROM EMPLOYEES
WHERE DEPARTMENT_ID IN (10,20,50,90);

