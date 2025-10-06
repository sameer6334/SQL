USE sameer;
CREATE TABLE accounts(
id INT,
balance DECIMAL(10,2) CHECK (balance >= 0)
);

SELECT * FROM accounts;

INSERT INTO accounts (id, balance) VALUES 
(1,56000),
(2,35000),
(3,-36);

CREATE TABLE college_students(
id INT,
age INT CONSTRAINT check_age CHECK (age>=5),
email VARCHAR(100) UNIQUE
);

SELECT * FROM college_students;

INSERT INTO college_students (id,age,email) VALUES
(1,18,"SAM@1"),
(2,19,"PATHAK@2"),
(3,4,"MISHRAJI@35");