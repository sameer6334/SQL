USE schooldb;
SELECT * FROM student;

-- To Retrieve speicif column from the table

SELECT name,age from student;

-- where clause is used based on conditions;

SELECT * FROM student WHERE grade = "10th";

SELECT * FROM student WHERE age >= 16;

SELECT * FROM student WHERE age BETWEEN 15 AND 18;

SELECT * FROM student WHERE age > 16 and grade = "10th";

SELECT * FROM student WHERE grade IN ("9th","10th");

SELECT * FROM student WHERE grade NOT IN ("9th","10th");

-- name starting with a

SELECT * FROM student WHERE name LIKE 'A%';

-- name not ending with a

SELECT * FROM student WHERE name NOT LIKE '%a';

SELECT * FROM student WHERE date_of_birth IS NULL;

SELECT * FROM student WHERE grade IS NOT NULL;

SELECT * FROM student WHERE grade = '10th' AND age > 16;

SELECT* FROM student WHERE grade = "10th" OR age > 16;

SELECT* FROM student WHERE (grade = "10th" OR grade = "11th") AND age > 16;

-- Sorting Results with ORDER BY

SELECT  * FROM student ORDER BY AGE DESC;

SELECT * FROM student ORDER BY age ASC;

-- Limiting Results with LIMIT

SELECT * FROM student LIMIT 5;

SELECT * FROM student ORDER BY age ASC LIMIT 5;

SELECT * FROM student ORDER BY age ASC LIMIT 5,10;

SELECT * FROM student
WHERE date_of_birth LIKE '____-__-03';
