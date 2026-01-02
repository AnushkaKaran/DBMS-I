-- USE CTRL K C FOR COMMENT

--MATHS FUNCTIONS--
--PART A--

--1. Display the result of 5 multiply by 30. 
SELECT 5*30 AS RESULT;

--2. Find out the absolute value of -25, 25, -50 and 50. 
SELECT ABS(-25), ABS(25), ABS(-50), ABS(50);

--3. Find smallest integer value that is greater than or equal to 25.2, 25.7 and -25.2.
SELECT CEILING(25.2), CEILING(25.7), CEILING(-25.2);

--4. Find largest integer value that is smaller than or equal to 25.2, 25.7 and -25.2.
SELECT FLOOR(25.2), FLOOR(25.7), FLOOR(-25.2);

--5. Find out remainder of 5 divided 2 and 5 divided by 3. 
SELECT 5 % 2 AS Remainder_5_Div_2;
SELECT 5 % 3 AS Remainder_5_Div_3;

--6. Find out value of 3 raised to 2nd power and 4 raised 3rd power.
SELECT POWER(3,2) , POWER(4,3);

--7. Find out the square root of 25, 30 and 50. 
SELECT SQRT(25), SQRT(30), SQRT(50);

--8. Find out the square of 5, 15, and 25.
SELECT SQUARE(5), SQUARE(15), SQUARE(25);

--9. Find out the value of PI.
SELECT PI() AS PIE_VALUE;

--10. Find out round value of 157.732 for 2, 0 and -2 decimal points.
SELECT ROUND(157.732,2), ROUND(157.732,0), ROUND(157.732,-2);

--11. Find out exponential value of 2 and 3. 
SELECT POWER(2,3);
SELECT POWER(3,2);

--12. Find out logarithm having base e of 10 and 2.
SELECT LOG(10) AS Natural_Log_Of_10, LOG(2) AS Natural_Log_Of_2;

--SELECT LOG(10,2); THE SECOND ATTRIBUTE(2) IS THE BASE HERE
   
--13. Find out logarithm having base b having value 10 of 5 and 100. 
SELECT LOG(5,10) AS ANSWER1, LOG(100,10) AS ANSWER2;

--14. Find sine, cosine and tangent of 3.1415. 
SELECT SIN(DEGREES(3.1415)) AS SINE_VALUE;
SELECT COS(DEGREES(3.1415)) AS COS_VALUE;
SELECT TAN(DEGREES(3.1415)) AS TAN_VALUE;

--15. Find sign of -25, 0 and 25.
SELECT SIGN(-25), SIGN(0), SIGN(25);

--16. Generate random number using function.
SELECT RAND() AS Random_Value;

--PART B--

CREATE TABLE EMP_MASTERS(
	EMPNO INT,
	EMPNAME VARCHAR(20),
	JOININGDATE DATETIME,
	SALARY DECIMAL(10,2),
	COMMISSION INT,
	CITY VARCHAR(20),
	DEPTCODE VARCHAR(10)
);

--DROP TABLE EMP_MASTERS;

INSERT INTO EMP_MASTERS VALUES 
(101,'KEYUR','2005-01-02',12000.00,4500,'RAJKOT','3@G'),
(102,'HARDIK','2015-02-04',14000.00,2500,'AHMEDABAD','3@'),
(103,'KAJAL','2014-03-06',15000.00,3000,'BARODA','3-GD'),
(104,'BHOOMI','2023-06-05',12500.00,1000,'AHMEDABAD','1A3D'),
(105,'HARMIT','2015-02-04',14000.00,2000,'RAJKOT','312A');

SELECT * FROM EMP_MASTERS;

--1. Display the result of Salary plus Commission.
SELECT (SALARY + COMMISSION) AS RESULT
FROM EMP_MASTERS;

--2. Find smallest integer value that is greater than or equal to 55.2, 35.7 and -55.2. 
SELECT CEILING(55.2), CEILING(35.7), CEILING(-55.2);

--3. Find largest integer value that is smaller than or equal to 55.2, 35.7 and -55.2.
SELECT FLOOR(55.2), FLOOR(35.7), FLOOR(-55.2);

--4. Find out remainder of 55 divided 2 and 55 divided by 3.
SELECT 55 % 2 AS Remainder;
SELECT 55 % 3 AS Remainder_55_Div_3;

--5. Find out value of 23 raised to 2nd power and 14 raised 3rd power.
SELECT POWER(23,2), POWER(14,3);


--PART C--

--1. Retrieve the details of employees whose total earnings (Salary + Commission) are greater than 15000. 
SELECT *
FROM EMP_MASTERS
WHERE Salary + Commission > 15000;

--2. Find the details of employees whose commission is more than 25% of their salary. 
SELECT *
FROM EMP_MASTERS
WHERE COMMISSION > SALARY*0.25;

--3. List the employees who joined before 2005 and whose total earnings (Salary + Commission) are greater 
--than 15000. 
SELECT *
FROM EMP_MASTERS
WHERE JOININGDATE < '2005-01-01'AND (Salary + Commission) > 15000;

--4. Find employees whose total earnings (Salary + Commission) are at least double their salary.
SELECT *
FROM EMP_MASTERS
WHERE Salary + Commission >= 2*SALARY;


---STRING FUNCTIONS---
--PART A--

--1. Find the length of following. (I) NULL    (II) ‘   hello     ’   (III)  Blank 
SELECT LEN('NULL');
SELECT LEN(' HELLO ');
SELECT LEN('BLANK');

--2. Display your name in lower & upper case. 
SELECT LOWER('DARSHAN UNIVERSITY');
SELECT UPPER('darshan university');

--3. Display first three characters of your name.
SELECT LEFT('DARSHAN',3);

--4. Display 3rd to 10th character of your name.
SELECT SUBSTRING('UNIVERSITY',3,8);

--5. Write a query to convert ‘abc123efg’ to ‘abcXYZefg’ & ‘abcabcabc’ to ‘ab5ab5ab5’ using REPLACE.
SELECT REPLACE('ABC123EFG','123','XYZ');
SELECT REPLACE('ABCABCABC', 'C' ,'5');

--6. Write a query to display ASCII code for ‘a’,’A’,’z’,’Z’, 0, 9.
SELECT ASCII('a');
SELECT ASCII('A');
SELECT ASCII('z');
SELECT ASCII('Z');
SELECT ASCII('0');
SELECT ASCII('9');

--7. Write a query to display character based on number 97, 65,122,90,48,57.
SELECT CHAR(97), CHAR(65), CHAR(122), CHAR(90), CHAR(48), CHAR(57);

--8. Write a query to remove spaces from left of a given string ‘ hello world  ‘. 
SELECT LTRIM(' HELLO WORLD ');

--9. Write a query to remove spaces from right of a given string ‘ hello world  ‘. 
SELECT RTRIM(' HELLO WORLD ');

--10. Write a query to display first 4 & Last 5 characters of ‘SQL Server’.
SELECT LEFT('SQL SERVER',4);
SELECT RIGHT('SQL SERVER',5);

--11. Write a query to convert a string ‘1234.56’ to number (Use cast and convert function). 
SELECT CAST('1234.56' AS FLOAT);
SELECT CONVERT(FLOAT,'1234.56');

--12. Write a query to convert a float 10.58 to integer (Use cast and convert function).
SELECT CAST(10.58 AS INT);
SELECT CONVERT(INT,10.58);

--13. Put 10 space before your name using function.
SELECT SPACE(10) + 'DARSHAN';

--14. Combine two strings using + sign as well as CONCAT (). 
SELECT 'HELLO'+''+'WORLD' AS USING_PLUS;
SELECT CONCAT('HELLO','WORLD') AS USING_CONCAT;

--15. Find reverse of “Darshan”. 
SELECT REVERSE('DARSHAN');

--16. Repeat your name 3 times.
SELECT REPLICATE('DARSHAN ',3);


--PART B--

--1. Find the length of EMP Name and City columns. 
SELECT LEN(EMPNAME) AS NAME, 
LEN(CITY) AS CITY
FROM EMP_MASTERS;

--2. Display EMP Name and City columns in lower & upper case.
SELECT LOWER(EMPNAME), LOWER(CITY)
FROM EMP_MASTERS;

SELECT UPPER(EMPNAME), UPPER(CITY)
FROM EMP_MASTERS;

--3. Display first three characters of EMP Name column.
SELECT LEFT(EMPNAME , 3)
FROM EMP_MASTERS;

--4. Display 3rd to 10th character of city column.
SELECT SUBSTRING(CITY,3,8)
FROM EMP_MASTERS;

--5. Write a query to display first 4 & Last 5 characters of EMP Name column.
SELECT LEFT(EMPNAME, 4), RIGHT(EMPNAME, 5)
FROM EMP_MASTERS;


--PART C--

--1. Put 10 space before EMP Name using function. 
SELECT SPACE(10) + EMPNAME
FROM EMP_MASTERS;

--2. Combine EMP Name and city columns using + sign as well as CONCAT ().
SELECT CONCAT(EMPNAME,CITY) AS USING_CONCATINATION
FROM EMP_MASTERS;

SELECT EMPNAME+CITY AS USING_PLUS
FROM EMP_MASTERS;

--3. Combine all columns using + sign as well as CONCAT ().
SELECT CONCAT_WS('#',EMPNO,EMPNAME,JOININGDATE,SALARY,COMMISSION,CITY,DEPTCODE) AS USING_CONCATINATION
FROM EMP_MASTERS;

SELECT CAST(EMPNO AS VARCHAR)+','+EMPNAME+','+CAST(JOININGDATE AS VARCHAR)+','+CAST(SALARY AS VARCHAR)+','+CAST(COMMISSION AS VARCHAR)+','+CITY+','+DEPTCODE AS USING_PLUS
FROM EMP_MASTERS;

--4. Combine the result as < EMP Name > Lives in <City>.
SELECT EMPNAME+ SPACE(1) +'LIVES IN'+SPACE(1) +CITY
FROM EMP_MASTERS

--5. Combine the result as ‘EMP no of < EMP Name> is <EmpNo> .
SELECT 'EMP NO OF'+SPACE(1)+EMPNAME+SPACE(1)+'IS'+SPACE(1)+CAST(EMPNO AS VARCHAR)
FROM EMP_MASTERS;

--6. Retrieve the names of all employee where the third character of the Name is a vowel.
SELECT EMPNAME 
FROM EMP_MASTERS
WHERE SUBSTRING(EMPNAME, 3, 1) IN ('a','e','i','o','u','A','E','I','O','U');

--7. Concatenate the name and city of students who have a name that ends with the letter 'r' and a city that 
--starts with 'R'.
SELECT CONCAT(EMPNAME,CITY) 
FROM EMP_MASTERS
WHERE EMPNAME LIKE '%R' AND CITY LIKE 'R%';


-- DATE FUNCTIONS--

--PART A--
--1. Write a query to display the current date & time. Label the column Today_Date.
SELECT GETDATE() AS TODAY_DATE;

--2. Write a query to find new date after 365 day with reference to today.
SELECT DATEADD(DAY,365,GETDATE()) AS DATE;

--3. Display the current date in a format that appears as may 5 1994 12:00AM.
SELECT FORMAT(GETDATE(), 'MMM d yyyy hh:mmtt') AS FormattedDate;

--4. Display the current date in a format that appears as 03 Jan 1995.
SELECT FORMAT(GETDATE(), 'dd MMM yyyy') AS FormattedDate;

--5. Display the current date in a format that appears as Jan 04, 96.
SELECT FORMAT(GETDATE(), 'MMM d, yy ') AS FormattedDate;

--6. Write a query to find out total number of months between 31-Dec-08 and 31-Mar-09. 
SELECT DATEDIFF(MONTH,'31-Dec-08','31-Mar-09');

--7. Write a query to find out total number of hours between 25-Jan-12 7:00 and 26-Jan-12 10:30.
SELECT DATEDIFF(HOUR,'25-Jan-12 7:00','26-Jan-12 10:30');

--8. Write a query to extract Day, Month, Year from given date 12-May-16.
SELECT DATEPART(DAY,'12-MAY-16') AS 'DAY';
SELECT DATEPART(MONTH,'12-MAY-16') AS 'MONTH';
SELECT DATEPART(YEAR,'12-MAY-16') AS 'YEAR';

--9. Write a query that adds 5 years to current date.
SELECT DATEADD(YEAR,5,GETDATE());

--10. Write a query to subtract 2 months from current date.
SELECT DATEADD(MONTH, -2, GETDATE()) AS AdjustedDate;

--11. Extract month from current date using datename () and datepart () function.
SELECT DATEPART(MONTH,GETDATE()) AS 'MONTH';
SELECT DATENAME(MONTH, GETDATE()) AS 'MONTH_NAME';

--12. Write a query to find out last date of current month.
SELECT EOMONTH(GETDATE());

--13. Calculate your age in years and months.
SELECT DATEDIFF(YEAR,'2007-04-23',GETDATE());
SELECT DATEDIFF(MONTH, '2007-04-23', GETDATE()) AS age_Months;

--PART B--

--1. Write a query to find new date after 365 days with reference to JoiningDate. 
SELECT DATEADD(DAY,365,JOININGDATE) 
FROM EMP_MASTERS;

--2. Write a query to find out total number of months between JoiningDate and 31-Mar-09.
SELECT DATEDIFF(MONTH,'2009-03-31',JOININGDATE)
FROM EMP_MASTERS;

--3. Write a query to find out total number of years between JoiningDate and 14-Sep-10. 
SELECT DATEDIFF(YEAR,'2010-09-14',JOININGDATE)
FROM EMP_MASTERS;

--PART C--

--1. Write a query to extract Day, Month, Year from JoiningDate.
SELECT DATEPART(DAY,JOININGDATE) AS 'DAY'
FROM EMP_MASTERS;
SELECT DATEPART(MONTH,JOININGDATE) AS 'MONTH'
FROM EMP_MASTERS;
SELECT DATEPART(YEAR,JOININGDATE) AS 'YEAR'
FROM EMP_MASTERS;

--2. Write a query that adds 5 years to JoiningDate. 
SELECT DATEADD(YEAR,5,JOININGDATE)
FROM EMP_MASTERS;

--3. Write a query to subtract 2 months from JoiningDate.
SELECT DATEADD(MONTH,-2,JOININGDATE)
FROM EMP_MASTERS;

--4. Extract month from JoiningDate using datename () and datepart () function.

--5. Select employee who joined between the 1st and 15th of any month in any year. 
--6. Find employee whose JoiningDate is the last day of any month. 
--7. List employee whose JoiningDate is during a leap year.
