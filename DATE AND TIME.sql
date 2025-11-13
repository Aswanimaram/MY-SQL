-- select database
use dql_datasets;

-- return current time, date and timestamp
SELECT CURTIME(), CURDATE(), NOW();
SELECT CURRENT_TIME(), CURRENT_DATE(), CURRENT_TIMESTAMP();

-- return year, month, day from current date
 SELECT YEAR(CURDATE()),MONTH(CURDATE()), DAY(CURDATE());
 
 -- return hours, minutes, seconds, from current timestamp
 SELECT HOUR(NOW()), MINUTE(NOW()), SECOND(NOW());
 
 -- return current quarter and week
 SELECT QUARTER(CURRENT_DATE()) AS CURRENT_QUARTER;
 
 -- from employees table hiredate format change to 10/12/2025
DESC EMPLOYEES;
SELECT HIRE_DATE, STR_TO_DATE(HIRE_DATE, '%d-%b-%Y') FROM EMPLOYEES;
SELECT HIRE_DATE,DATE_FORMAT( STR_TO_DATE(HIRE_DATE, '%d-%b-%Y'),'%d/%m/%Y') FROM EMPLOYEES;
 
 -- find total employees count related to day of hiredate
 SELECT DAY(STR_TO_DATE(HIRE_DATE, '%d-%b-%Y')), COUNT(*) FROM EMPLOYEES
 GROUP BY DAY(STR_TO_DATE(HIRE_DATE, '%d-%b-%Y'));
 
 -- return total_hire_month_salary as sum of salary as per the month of hiredate and 
					-- sort by total_hire_month_salary
SELECT MONTH(STR_TO_DATE(HIRE_DATE, '%d-%b-%Y')), SUM(SALARY) AS TOTAL_HIRE_MONTH_SALARY FROM EMPLOYEES
GROUP BY MONTH(STR_TO_DATE(HIRE_DATE, '%d-%b-%Y'))
ORDER BY TOTAL_HIRE_MONTH_SALARY DESC; 