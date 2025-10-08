USE sameerjoins;
SELECT * FROM marks;

-- The UNION operator is used to combine the result sets of two or more SELECT statements into a single result.

SELECT student_id FROM  marks
UNION
SELECT id FROM students;

-- It helps when:

-- You're pulling similar data from different tables.
-- You want to merge results from multiple queries into one list.

-- When UNION Works
-- Same number of columns in all SELECT statements.
-- Compatible data types in corresponding columns.
-- Columns will be matched by position, not by name.

-- When UNION Doesn't Work
-- If the number of columns is different:

-- If the data types don’t match:

DROP TABLE IF EXISTS EMPLOYEES;

CREATE TABLE EMPLOYEES (
    EMPLOYEE_ID INT PRIMARY KEY AUTO_INCREMENT,
    FIRST_NAME VARCHAR(50),
    LAST_NAME VARCHAR(50),
    DEPARTMENT VARCHAR(50),
    HIRE_DATE DATE,
    SALARY DECIMAL(10, 2),
    IS_ACTIVE BOOLEAN
);

INSERT INTO EMPLOYEES (FIRST_NAME, LAST_NAME, DEPARTMENT, HIRE_DATE, SALARY, IS_ACTIVE)
VALUES
('Amit', 'Sharma', 'HR', '2021-05-10', 45000.00, TRUE),
('Priya', 'Patel', 'Finance', '2020-03-22', 52000.00, TRUE),
('Rohan', 'Mehta', 'IT', '2019-11-15', 60000.00, TRUE),
('Neha', 'Desai', 'Marketing', '2022-01-05', 40000.00, TRUE),
('Vikas', 'Singh', 'Operations', '2018-08-12', 58000.00, FALSE),
('Kiran', 'Joshi', 'Sales', '2023-02-28', 39000.00, TRUE),
('Sneha', 'Nair', 'Admin', '2021-09-17', 42000.00, TRUE);

SELECT * FROM EMPLOYEES;

CREATE TABLE emp_personal (
    personal_id INT AUTO_INCREMENT PRIMARY KEY,
    employee_id INT,
    date_of_birth DATE,
    phone_number VARCHAR(15),
    email VARCHAR(100),
    address TEXT,
    marital_status VARCHAR(20),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

INSERT INTO emp_personal 
(employee_id, date_of_birth, phone_number, email, address, marital_status)
VALUES
(1, '1990-05-14', '9876543210', 'amit.sharma@example.com', 'Ahmedabad, Gujarat', 'Married'),
(2, '1994-09-22', '9823456789', 'priya.patel@example.com', 'Surat, Gujarat', 'Single'),
(3, '1992-12-10', '9898765432', 'rohan.mehta@example.com', 'Vadodara, Gujarat', 'Married'),
(4, '1996-07-01', '9812345678', 'neha.rana@example.com', 'Rajkot, Gujarat', 'Single'),
(5, '1998-02-18', '9901234567', 'karan.desai@example.com', 'Gandhinagar, Gujarat', 'Single'),
(6, '1993-04-25', '9976543210', 'sneha.shah@example.com', 'Bhavnagar, Gujarat', 'Married'),
(7, '1995-11-05', '9956784321', 'rahul.joshi@example.com', 'Jamnagar, Gujarat', 'Single');

SELECT email,address FROM emp_personal
UNION
SELECT first_name,last_name FROM employees;

SELECT student_id FROM  marks
UNION ALL
SELECT id FROM students;

