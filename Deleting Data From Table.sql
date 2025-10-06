-- Deleting Data From A table
use schooldb;

DELETE FROM student WHERE  date_of_birth IS NULL;

SELECT *FROM student;

-- Delete Rows Using Comparison Operators

DELETE FROM student WHERE age = 18;

SELECT *FROM student;

DELETE FROM student WHERE age > 22;

SELECT *FROM student;

DELETE FROM student;

SELECT *FROM student;

DROP TABLE student;

SHOW TABLES;