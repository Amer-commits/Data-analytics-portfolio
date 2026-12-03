--Level 1 – SELECT and DISTINCT

--Q1. Display all columns from the Production.Product table.

SELECT * FROM Production.Product;

--Q2. Display only the Name column from Production.Product.

SELECT Name FROM Production.Product;

--Q3. Display ProductID, Name, and ListPrice from Production.Product.

SELECT ProductID, Name, ListPrice
FROM Production.Product;

--Q4. Display all unique values from the Color column.

SELECT DISTINCT Color
FROM Production.Product;

--Level 2 – WHERE and logical operators

--Q5. Display products whose ListPrice is greater than 100.

SELECT Name, ListPrice
FROM Production.Product
WHERE ListPrice > 100;

--Q6. Display products whose Color is Black.

SELECT Name, Color
FROM Production.Product
WHERE Color = 'Black';

--Q7. Display products whose Color is either Black or Red.

--Using OR:

SELECT Name, Color
FROM Production.Product
WHERE Color = 'Black' OR Color = 'Red';

--Using IN:

SELECT Name, Color
FROM Production.Product
WHERE Color IN ('Black', 'Red');

--Q8. Display products whose ListPrice is greater than 100 AND whose Color is Black.

SELECT Name, Color, ListPrice
FROM Production.Product
WHERE ListPrice > 100 AND Color = 'Black';

--Level 3 – Data manipulation

--Q9. Insert a new record into a practice table you create. Give it three columns: StudentID, StudentName, and Age.

--Create the table:

CREATE TABLE student_data (
    student_id NVARCHAR(30) NOT NULL,
    student_name NVARCHAR(40) NOT NULL,
    age INT
);

--Insert the first record:

INSERT INTO student_data (student_id, student_name, age)
VALUES ('s1', 'josh', 14);

--Insert multiple records:

INSERT INTO student_data
VALUES
('s2', 'ramesh', 15),
('s3', 'ahmed', 13),
('s4', 'mujju', 15);

--Q10. Update the age of one student in your practice table, then delete that student's record.

--Update:

UPDATE student_data
SET age = 19
WHERE student_name = 'ahmed';

--Delete:

DELETE FROM student_data
WHERE age = 19 AND student_name = 'ahmed';

--Verify the remaining records:

SELECT *
FROM student_data;