CREATE DATABASE schooldb;
USE schooldb;
-- creating table
CREATE TABLE student(
id INT PRIMARY KEY,
name VARCHAR(100),
age INT,
grade VARCHAR(10),
date_of_birth DATE
);
SELECT * FROM student;

DESCRIBE student;

-- INSERTING THE DATA

INSERT INTO student(id,name,age,grade,date_of_birth) VALUES(
1,"ROHAN",18,"10TH","2006-02-15");

SELECT * FROM student;

INSERT INTO student(id,name,age,grade,date_of_birth) VALUES(
2,"SAMEER",20,"11th","2005-03-23");

SELECT * FROM student;

INSERT INTO student(id,name,age,grade,date_of_birth) VALUES(
3,"SHRADDHA",21,"12TH","2004-03-25");

SELECT * FROM student;

INSERT INTO student(id,name,age,grade,date_of_birth) VALUES (
4,"MISHRAJI",23,"12TH","2025-10-29");

SELECT * FROM student;

INSERT INTO student(id,name,age,grade,date_of_birth) VALUES(
5,"SAMEER",25,"08TH","2027-11-30");

SELECT * FROM student;

-- Insert All rows at once

INSERT INTO student (id, name, age, grade) VALUES
(15, 'Ayesha Khan', 16, '10th'),
(25, 'Ravi Sharma', 17, '11th'),
(35, 'Meena Joshi', 15, '9th'),
(45, 'Arjun Verma', 18, '12th'),
(55, 'Sara Ali', 16, '10th'),
(65, 'Karan Mehta', 17, '11th'),
(75, 'Tanya Roy', 15, '9th'),
(85, 'Vikram Singh', 18, '12th'),
(95, 'Anjali Desai', 16, '10th'),
(105, 'Farhan Zaidi', 17, '11th');

SELECT * FROM student;

INSERT INTO student (id, name, age, grade, date_of_birth) VALUES (6, 'Karan Mehta', 17, '11th', NULL);
INSERT INTO student (id, name, age, grade, date_of_birth) VALUES (7, 'Tanya Roy', 15, '9th', NULL);
INSERT INTO student (id, name, age, grade, date_of_birth) VALUES (8, 'Vikram Singh', 18, '12th', NULL);
INSERT INTO student (id, name, age, grade, date_of_birth) VALUES (9, 'Anjali Desai', 16, '10th', NULL);
INSERT INTO student (id, name, age, grade, date_of_birth) VALUES (10, 'Farhan Zaidi', 17, '11th', NULL);

SELECT * FROM student;
