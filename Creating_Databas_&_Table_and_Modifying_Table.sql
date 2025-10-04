USE sameer;
CREATE TABLE students(
id INT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(100) NOT NULL DEFAULT 'NO NAME',
age INT,
email VARCHAR(100) UNIQUE,
admission_date date
);
SELECT * FROM students;

SHOW TABLES;
DESCRIBE students;

RENAME TABLE students to school_students;
SHOW TABLES;

ALTER TABLE school_students RENAME COLUMN admission_date to admission_dt;

DESCRIBE school_students;

ALTER TABLE school_students DROP COLUMN admission_dt;

DESCRIBE school_students;

ALTER TABLE school_students ADD COLUMN admission_dt DATE;

DESCRIBE school_students;

ALTER TABLE school_students ADD COLUMN gender CHAR(20);

DESCRIBE school_students;

ALTER TABLE school_students ADD COLUMN is_passed BOOL DEFAULT TRUE;

DESCRIBE school_students;

ALTER TABLE school_students MODIFY COLUMN name VARCHAR(50) NOT NULL;

DESCRIBE school_students;

ALTER TABLE school_students MODIFY COLUMN name VARCHAR(50) AFTER is_passed;

DESCRIBE school_students;
