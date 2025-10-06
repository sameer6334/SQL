USE sameer;
SELECT * FROM school_students;

-- Check Autocommit Status

SELECT @@autocommit;

-- Disable Autocommit

SET autocommit = 0;

-- This allows you to group multiple statements into a transaction manually.

ALTER TABLE school_students DROP COLUMN admission_dt;

SELECT * FROM school_students;

INSERT INTO school_students (id,age,email,gender,is_passed,name) VALUES
(1,28,"SAME@","male",true,"sameer"),
(2,32,"SAME1@","male",true,"pathak");

START TRANSACTION;
UPDATE school_students SET age = age + 1 WHERE id = 1;
UPDATE school_students SET age = age - 1 WHERE id = 2;
COMMIT;

SELECT * FROM school_students;

START TRANSACTION;
UPDATE school_students SET gender = "female" WHERE id = 2;
UPDATE school_students SET gender = "female" WHERE id = 1;

SELECT * FROM school_students;

-- ROLLBACK
-- The ROLLBACK statement is used to undo changes made in the current transaction.
-- It is useful if something goes wrong or a condition is not met.

START TRANSACTION;

UPDATE school_students SET age = "1" WHERE id = 1;
UPDATE school_students SET age = 2 WHERE id = 2;

SELECT * FROM school_students;

ROLLBACK;

SELECT * FROM school_students;

SET autocommit = 1;
