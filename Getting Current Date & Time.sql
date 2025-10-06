SELECT CURRENT_DATE;
SELECT CURRENT_TIME;
SELECT CURRENT_TIMESTAMP;
SELECT NOW();

SELECT LOCALTIME;
SELECT LOCALTIMESTAMP;

-- These functions return the local date and time of the MySQL server, not the client's time zone.

USE sameer;
ALTER TABLE school_students ADD COLUMN Date_joined DATETIME DEFAULT (NOW());

SELECT * FROM school_students;

INSERT INTO school_students(id,age,email,gender,is_passed,name,Date_joined) VALUES
(3,25,"pathak@1","male",false,"shraddha",NOW());

SELECT * FROM school_students;

INSERT INTO school_students(id,age,email,gender,is_passed,name,Date_joined) VALUES
(4,26,"SAMEER@2","FEMALE",false,"mishraji",CURRENT_TIMESTAMP);


SELECT * FROM school_students;