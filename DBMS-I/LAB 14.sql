--LAB 14--

SELECT * FROM STUDENT_DATA;

SELECT * FROM DEPARTMENT;

SELECT * FROM ACADEMIC;

--PART A--

--1. Display details of students who are from computer department. 
SELECT RNO, NAME
FROM STUDENT_DATA
WHERE DID = (
	SELECT DID 
	FROM DEPARTMENT 
	WHERE DNAME = 'COMPUTER'
);
--2. Displays name of students whose SPI is more than 8. 
SELECT NAME
FROM STUDENT_DATA
WHERE RNO IN (
	SELECT RNO
	FROM ACADEMIC
	WHERE SPI > 8
);

--3. Display details of students of computer department who belongs to Rajkot city.
SELECT RNO, NAME
FROM STUDENT_DATA
WHERE DID = (
	SELECT DID 
	FROM DEPARTMENT 
	WHERE DNAME = 'COMPUTER'
) AND CITY='RAJKOT';

--4. Find total number of students of electrical department. 
SELECT COUNT(DID) AS TOTAL_ELECTRICAL_STUDENTS
FROM STUDENT_DATA
WHERE DID IN (
	SELECT DID
	FROM DEPARTMENT
	WHERE DNAME = 'ELECTRICAL'
);

--5. Display name of student who is having maximum SPI.
SELECT NAME
FROM STUDENT_DATA
WHERE RNO = (
	SELECT RNO
	FROM ACADEMIC
	WHERE SPI = (
		SELECT MAX(SPI)
		FROM ACADEMIC
	)
);
--6. Display details of students having more than 1 backlog.
SELECT COUNT(RNO) AS STUDENT_BACKLOGS
FROM STUDENT_DATA
WHERE RNO IN (
	SELECT RNO
	FROM ACADEMIC
	WHERE BKLOG>1
);


--PART B--

--1. Display name of students who are either from computer department or from mechanical department. 
SELECT NAME
FROM STUDENT_DATA
WHERE DID IN (
	SELECT DID
	FROM DEPARTMENT
	WHERE DNAME IN ('COMPUTER','MECHANICAL')
);

--2. Display name of students who are in same department as 102 studying in. 
SELECT NAME
FROM STUDENT_DATA
WHERE DID = (
    SELECT DID
    FROM STUDENT_DATA
    WHERE RNO = 102
);

--PART C--

--1. Display name of students whose SPI is more than 9 and who is from electrical department. 
SELECT NAME
FROM STUDENT_DATA
WHERE RNO IN (
	SELECT RNO
	FROM ACADEMIC
	WHERE SPI > 9
) 
AND DID IN (
	SELECT DID 
	FROM DEPARTMENT
	WHERE DNAME = 'ELECTRICAL'
);

--2. Display name of student who is having second highest SPI.
SELECT NAME
FROM STUDENT_DATA 
WHERE RNO = (
	SELECT RNO
	FROM ACADEMIC
	WHERE SPI = (
		SELECT TOP 1 SPI
		FROM ACADEMIC
		WHERE SPI < (SELECT MAX(SPI) FROM ACADEMIC)
		ORDER BY SPI DESC
	)
);

--3. Display city names whose students SPI is 9.2 
SELECT NAME, CITY
FROM STUDENT_DATA
WHERE RNO = (
	SELECT RNO
	FROM ACADEMIC
	WHERE SPI = 9.2
);

--4. Find the names of students who have more than the average number of backlogs across all students. 
SELECT RNO, NAME
FROM STUDENT_DATA
WHERE RNO IN (
	SELECT RNO
	FROM ACADEMIC 
	WHERE BKLOG > (SELECT AVG(BKLOG) FROM ACADEMIC)
);

--5. Display the names of students who are in the same department as the student with the highest SPI. 
SELECT Name
FROM STUDENT_DATA
WHERE DID = (
    SELECT DID
    FROM STUDENT_DATA
    WHERE Rno = (
        SELECT RNO
        FROM ACADEMIC
        WHERE SPI = (
            SELECT MAX(SPI)
            FROM ACADEMIC
        )
    )
);



---SET OPERATORS--

SELECT * FROM COMPUTER;
SELECT * FROM ELECTRICAL;

--1. Display name of students who is either in Computer or in Electrical. 
SELECT * FROM COMPUTER
UNION
SELECT * FROM ELECTRICAL;

--2. Display name of students who is either in Computer or in Electrical including duplicate data. 
SELECT * FROM COMPUTER
UNION ALL
SELECT * FROM ELECTRICAL;

--3. Display name of students who is in both Computer and Electrical.
SELECT * FROM COMPUTER
INTERSECT
SELECT * FROM ELECTRICAL;

--4. Display name of students who are in Computer but not in Electrical.
SELECT * FROM COMPUTER
EXCEPT
SELECT * FROM ELECTRICAL;

--5. Display name of students who are in Electrical but not in Computer. 
SELECT * FROM ELECTRICAL
INTERSECT
SELECT * FROM COMPUTER;

--6. Display all the details of students who are either in Computer or in Electrical. 
SELECT * FROM COMPUTER
UNION
SELECT * FROM ELECTRICAL;

--7. Display all the details of students who are in both Computer and Electrical.
SELECT * FROM COMPUTER
INTERSECT
SELECT * FROM ELECTRICAL;
