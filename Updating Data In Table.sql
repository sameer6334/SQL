-- Updating Data in a Table\
USE schooldb;
UPDATE student SET grade = "X" WHERE grade = "10th";
UPDATE student SET grade = "X";

SELECT * FROM student;

-- increase age by 1 for students younger than 18
UPDATE student SET age = age + 1 WHERE age > 18;
SELECT * FROM student;

UPDATE student SET grade = "Unknown" WHERE grade IS NULL;
SELECT * FROM student;

