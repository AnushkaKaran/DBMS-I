--first table is always primary key
--indices and keys then add 

SELECT * FROM DEPT;

SELECT * FROM PERSON;

-- PART A --

--1. Combine information from Person and Department table using cross join or Cartesian product. 
SELECT * 
FROM PERSON CROSS JOIN DEPT;

--2. Find all persons with their department name 
SELECT PERSON.PERSONNAME, DEPT.DepartmentName
FROM PERSON
JOIN DEPT
ON PERSON.DEPARTMENTID = DEPT.DepartmentID;

--3. Find all persons with their department name & code.
SELECT PERSON.PERSONNAME, DEPT.DepartmentName, DEPT.DepartmentCode
FROM PERSON
JOIN DEPT
ON PERSON.DEPARTMENTID = DEPT.DepartmentID;

--4. Find all persons with their department code and location.
SELECT PERSON.PERSONNAME, DEPT.DepartmentCode, DEPT.Location
FROM PERSON
JOIN DEPT
ON PERSON.DEPARTMENTID = DEPT.DepartmentID;

--5. Find the detail of the person who belongs to Mechanical department.
SELECT *
FROM PERSON
JOIN DEPT
ON PERSON.DEPARTMENTID = DEPT.DepartmentID
WHERE DEPT.DepartmentName = 'MECHANICAL';

--6. Final person’s name, department code and salary who lives in Ahmedabad city. 
SELECT PERSON.PERSONNAME, PERSON.SALARY,DEPT.DepartmentCode
FROM PERSON
JOIN DEPT
ON PERSON.DEPARTMENTID = DEPT.DepartmentID
WHERE PERSON.CITY = 'AHMEDABAD';

--7. Find the person's name whose department is in C-Block. 
SELECT PERSON.PERSONNAME
FROM PERSON
JOIN DEPT
ON PERSON.DEPARTMENTID = DEPT.DepartmentID
WHERE DEPT.LOCATION = 'C-BLOCK';

--8. Retrieve person name, salary & department name who belongs to Jamnagar city.
SELECT PERSON.PERSONNAME, PERSON.SALARY,DEPT.DepartmentName
FROM PERSON
JOIN DEPT
ON PERSON.DEPARTMENTID = DEPT.DepartmentID
WHERE PERSON.CITY = 'JAMNAGAR';

--9. Retrieve person’s detail who joined the Civil department after 1-Aug-2001.
SELECT *
FROM PERSON
JOIN DEPT
ON PERSON.DEPARTMENTID = DEPT.DepartmentID
WHERE DEPT.DepartmentName = 'CIVIL' AND PERSON.JOININGDATE > '2001-08-01';

--10. Display all the person's name with the department whose joining date difference with the current date is more than 365 days. 
SELECT PERSON.PERSONNAME, DEPT.DepartmentCode
FROM PERSON
JOIN DEPT
ON PERSON.DEPARTMENTID = DEPT.DepartmentID
WHERE DATEDIFF(DAY,PERSON.JOININGDATE,GETDATE())>365;

--11. Find department wise person counts. 
SELECT DEPT.DepartmentID,COUNT(PERSON.PERSONID) AS COUNT_PERSON
FROM PERSON
JOIN DEPT
ON PERSON.DEPARTMENTID = DEPT.DepartmentID
GROUP BY DEPT.DepartmentID;

--12. Give department wise maximum & minimum salary with department name. 
SELECT DEPT.DepartmentName,MAX(PERSON.SALARY) AS MAX_SAL,
MIN(PERSON.SALARY) AS MIN_SAL
FROM PERSON
JOIN DEPT
ON PERSON.DEPARTMENTID = DEPT.DepartmentID
GROUP BY DEPT.DepartmentName;

--13. Find city wise total, average, maximum and minimum salary.
SELECT DEPT.DepartmentName,MAX(PERSON.SALARY) AS MAX_SAL,
MIN(PERSON.SALARY) AS MIN_SAL, AVG(PERSON.SALARY) AS AVG_SAL,
SUM(PERSON.SALARY) AS TOTAL
FROM PERSON
JOIN DEPT
ON PERSON.DEPARTMENTID = DEPT.DepartmentID
GROUP BY DEPT.DepartmentName;

--14. Find the average salary of a person who belongs to Ahmedabad city.
SELECT DEPT.DepartmentName,AVG(PERSON.SALARY) AS AVG_SAL
FROM PERSON
FULL OUTER JOIN DEPT
ON PERSON.DEPARTMENTID = DEPT.DepartmentID
WHERE PERSON.CITY = 'AHMEDABAD'
GROUP BY DEPT.DepartmentName;

--OR

SELECT AVG(Salary) AS AVG_SAL
FROM PERSON
WHERE City = 'Ahmedabad';

--15. Produce Output Like: <PersonName> lives in <City> and works in <DepartmentName> Department. (In 
--single column)
SELECT CONCAT(P.PERSONNAME, ' lives in ', P.CITY, ' and works in ', D.DepartmentName, ' Department.') AS INFO
FROM PERSON P
JOIN DEPT D ON P.DEPARTMENTID = D.DepartmentID;

--PART B--

--1. Produce Output Like: <PersonName> earns <Salary> from <DepartmentName> department monthly. (In 
--single column) 
SELECT CONCAT(P.PERSONNAME, ' EARNS ', P.SALARY , ' FROM ', D.DepartmentName, ' DEPARTMENT MONTHLY') AS INFO
FROM PERSON P
JOIN DEPT D ON P.DEPARTMENTID = D.DepartmentID;

--2. Find city & department wise total, average & maximum salaries.
SELECT P.CITY, D.DEPARTMENTNAME,
SUM(P.Salary) AS TotalSalary,
AVG(P.Salary) AS AverageSalary,
MAX(P.Salary) AS MaxSalary
FROM PERSON P
JOIN DEPT D 
ON P.DepartmentID = D.DepartmentID
GROUP BY P.City, D.DepartmentName;

--3. Find all persons who do not belong to any department. 
SELECT *
FROM PERSON
WHERE DepartmentID IS NULL;

--4. Find all departments whose total salary is exceeding 100000.
SELECT D.DepartmentName,
SUM(P.Salary) AS TotalSalary
FROM DEPT D
JOIN PERSON P 
ON D.DepartmentID = P.DepartmentID
GROUP BY D.DepartmentName
HAVING SUM(P.Salary) > 100000;

--PART C--

--1. List all departments who have no person. 
SELECT D.DepartmentName
FROM DEPT D
LEFT JOIN PERSON P 
ON D.DepartmentID = P.DEPARTMENTID
WHERE P.PERSONID IS NULL;

--2. List out department names in which more than two persons are working. 
SELECT D.DepartmentName, COUNT(P.PERSONID) AS NumberOfEmployees
FROM DEPT D
JOIN PERSON P 
ON D.DepartmentID = P.DEPARTMENTID
GROUP BY D.DepartmentName
HAVING COUNT(P.PERSONID) > 2;

--3. Give a 10% increment in the computer department employee’s salary. (Use Update) 
UPDATE PERSON
SET PERSON.SALARY = PERSON.SALARY + (PERSON.SALARY*0.1)
FROM PERSON
JOIN DEPT
ON DEPT.DepartmentID = PERSON.DEPARTMENTID
WHERE DEPT.DepartmentCode = 'CE';

SELECT * FROM PERSON;