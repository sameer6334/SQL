-- GROUP BY in MySQL
-- The GROUP BY clause is used when you want to group rows that have the same values in specified columns.
-- It’s usually combined with aggregate functions like COUNT(), SUM(), AVG(), MAX(), or MIN().

-- We are telling MySQL:
-- “Group these rows together by this column, and then apply an aggregate function to each group.”

SELECT * FROM employees;

INSERT INTO employees (first_name, last_name, department, hire_date, salary, is_active) VALUES
('Amit', 'Sharma', 'HR', '2020-01-10', 45000.00, TRUE),
('Priya', 'Patel', 'Finance', '2021-03-22', 52000.00, TRUE),
('Rohan', 'Mehta', 'IT', '2019-07-15', 60000.00, TRUE),
('Neha', 'Rana', 'Marketing', '2022-04-01', 48000.00, TRUE),
('Karan', 'Desai', 'Operations', '2020-11-18', 51000.00, TRUE),
('Sneha', 'Shah', 'HR', '2018-05-27', 47000.00, TRUE),
('Rahul', 'Joshi', 'Finance', '2021-09-12', 55000.00, TRUE),
('Isha', 'Trivedi', 'IT', '2020-08-25', 62000.00, TRUE),
('Harsh', 'Patel', 'Marketing', '2022-02-10', 49500.00, TRUE),
('Meena', 'Soni', 'Operations', '2019-10-05', 50500.00, TRUE),
('Vivek', 'Nair', 'Finance', '2021-04-11', 56000.00, TRUE),
('Rupal', 'Bhatt', 'IT', '2020-03-20', 63000.00, TRUE),
('Dhruv', 'Modi', 'HR', '2019-09-30', 46000.00, TRUE),
('Tina', 'Jadeja', 'Operations', '2018-12-22', 50000.00, TRUE),
('Parth', 'Vyas', 'Finance', '2022-07-19', 54000.00, TRUE),
('Anjali', 'Purohit', 'Marketing', '2020-05-08', 49000.00, TRUE),
('Milan', 'Suthar', 'IT', '2019-06-25', 61000.00, TRUE),
('Rekha', 'Naik', 'HR', '2021-10-03', 47000.00, TRUE),
('Nilesh', 'Chauhan', 'Operations', '2020-09-12', 52000.00, TRUE),
('Krupa', 'Panchal', 'Finance', '2021-08-11', 53000.00, TRUE),
('Jay', 'Shukla', 'IT', '2020-02-16', 64000.00, TRUE),
('Riya', 'Bhagat', 'HR', '2022-05-21', 48000.00, TRUE),
('Manav', 'Rai', 'Operations', '2019-01-05', 52000.00, TRUE),
('Komal', 'Acharya', 'Finance', '2020-03-11', 54000.00, TRUE),
('Arjun', 'Prajapati', 'Marketing', '2022-06-15', 49000.00, TRUE),
('Nidhi', 'Dave', 'HR', '2019-07-20', 46000.00, TRUE),
('Deep', 'Joshi', 'Finance', '2021-03-29', 55000.00, TRUE),
('Kanika', 'Pandya', 'Operations', '2020-11-30', 50500.00, TRUE),
('Vishal', 'Mistry', 'IT', '2018-08-17', 62000.00, TRUE),
('Aarti', 'Singh', 'HR', '2019-05-05', 47500.00, TRUE),
('Yash', 'Kapadia', 'Marketing', '2022-01-19', 49000.00, TRUE),
('Hetal', 'Gohil', 'Operations', '2019-09-11', 52000.00, TRUE),
('Sagar', 'Makwana', 'Finance', '2020-12-01', 53000.00, TRUE),
('Pooja', 'Iyer', 'IT', '2021-07-24', 61000.00, TRUE),
('Ronit', 'Tiwari', 'Finance', '2018-04-09', 56000.00, TRUE),
('Jinal', 'Gandhi', 'Operations', '2020-05-30', 52000.00, TRUE),
('Sahil', 'Solanki', 'IT', '2022-03-16', 60000.00, TRUE),
('Mitali', 'Patel', 'HR', '2019-10-18', 48000.00, TRUE),
('Chirag', 'Soni', 'Marketing', '2020-02-09', 49500.00, TRUE),
('Tanya', 'Menon', 'Operations', '2021-06-26', 50500.00, TRUE),
('Aakash', 'Thakor', 'Finance', '2022-01-15', 53000.00, TRUE),
('Shruti', 'Desai', 'IT', '2018-03-28', 61000.00, TRUE),
('Dev', 'Brahmbhatt', 'HR', '2019-09-09', 47000.00, TRUE),
('Anita', 'Rawal', 'Marketing', '2022-02-23', 49000.00, TRUE),
('Tarun', 'Modi', 'Finance', '2021-10-28', 54000.00, TRUE),
('Jaya', 'Raval', 'IT', '2020-04-18', 62000.00, TRUE),
('Sameer', 'Kadam', 'Operations', '2019-06-20', 50000.00, TRUE),
('Niyati', 'Sharma', 'HR', '2020-11-22', 48000.00, TRUE),
('Anmol', 'Naik', 'Finance', '2021-09-05', 53000.00, TRUE),
('Trupti', 'Sheth', 'IT', '2018-10-16', 61000.00, TRUE),
('Jatin', 'Parekh', 'Operations', '2022-04-14', 50500.00, TRUE),
('Mona', 'Pandit', 'Finance', '2020-01-11', 54000.00, TRUE),
('Rohit', 'Bhatt', 'HR', '2021-08-03', 47000.00, TRUE),
('Disha', 'Mehta', 'Marketing', '2019-12-27', 49500.00, TRUE),
('Yogesh', 'Shah', 'IT', '2020-05-12', 63000.00, TRUE),
('Pallavi', 'Patel', 'Finance', '2022-07-28', 54000.00, TRUE),
('Rahul', 'Gandhi', 'Operations', '2019-09-07', 52000.00, TRUE),
('Sonali', 'Raj', 'HR', '2020-03-23', 47000.00, TRUE),
('Bhavesh', 'Mistry', 'Finance', '2021-10-05', 55000.00, TRUE),
('Riddhi', 'Nair', 'IT', '2022-02-19', 61000.00, TRUE),
('Alok', 'Patel', 'Operations', '2020-09-25', 51000.00, TRUE),
('Sonam', 'Trivedi', 'Finance', '2019-07-14', 53000.00, TRUE),
('Tejas', 'Bhagat', 'HR', '2021-06-09', 48000.00, TRUE),
('Kirti', 'Doshi', 'IT', '2020-05-11', 64000.00, TRUE),
('Manisha', 'Modi', 'Finance', '2019-08-29', 52000.00, TRUE),
('Deepak', 'Joshi', 'Operations', '2021-03-03', 50500.00, TRUE),
('Kavya', 'Soni', 'Marketing', '2020-07-28', 49000.00, TRUE),
('Ronak', 'Shah', 'IT', '2018-12-22', 61000.00, TRUE),
('Payal', 'Purohit', 'HR', '2022-05-01', 47500.00, TRUE),
('Siddharth', 'Mehra', 'Finance', '2019-10-30', 55000.00, TRUE),
('Khushi', 'Rathod', 'Operations', '2020-02-12', 52000.00, TRUE),
('Gaurav', 'Patel', 'IT', '2021-01-21', 63000.00, TRUE),
('Ritika', 'Naik', 'Finance', '2020-09-14', 53000.00, TRUE),
('Vimal', 'Shukla', 'HR', '2019-05-06', 46000.00, TRUE),
('Divya', 'Menon', 'Operations', '2021-11-18', 51000.00, TRUE),
('Hemant', 'Iyer', 'Finance', '2019-07-09', 54000.00, TRUE),
('Pragya', 'Singh', 'IT', '2020-10-22', 62000.00, TRUE),
('Parag', 'Trivedi', 'Operations', '2019-02-25', 52000.00, TRUE),
('Snehal', 'Desai', 'Finance', '2022-06-17', 53000.00, TRUE),
('Naman', 'Shah', 'IT', '2020-08-09', 60000.00, TRUE),
('Aarti', 'Patel', 'HR', '2018-09-15', 47000.00, TRUE),
('Mehul', 'Iyer', 'Finance', '2021-02-22', 55000.00, TRUE),
('Tina', 'Modi', 'Operations', '2020-03-18', 50500.00, TRUE),
('Raj', 'Shah', 'Marketing', '2019-10-10', 49000.00, TRUE),
('Sejal', 'Nair', 'IT', '2022-01-05', 62000.00, TRUE),
('Rahul', 'Menon', 'Finance', '2020-07-14', 54000.00, TRUE),
('Kruti', 'Patel', 'HR', '2019-06-08', 47000.00, TRUE),
('Harshit', 'Vyas', 'Operations', '2021-09-11', 51000.00, TRUE),
('Jinal', 'Modi', 'Finance', '2022-03-27', 55000.00, TRUE),
('Vivek', 'Doshi', 'IT', '2020-11-25', 64000.00, TRUE),
('Mansi', 'Trivedi', 'HR', '2018-04-12', 48000.00, TRUE),
('Umang', 'Patel', 'Finance', '2021-05-29', 53000.00, TRUE),
('Nikita', 'Iyer', 'IT', '2020-10-21', 61000.00, TRUE),
('Rajdeep', 'Shah', 'Finance', '2022-08-09', 54000.00, TRUE),
('Kajal', 'Naik', 'Operations', '2019-12-30', 52000.00, TRUE),
('Pritesh', 'Desai', 'HR', '2020-06-03', 47000.00, TRUE),
('Meera', 'Patel', 'Finance', '2021-02-10', 53000.00, TRUE),
('Arvind', 'Shah', 'IT', '2020-08-18', 62000.00, TRUE),
('Neha', 'Soni', 'Marketing', '2022-04-19', 49500.00, TRUE),
('Alok', 'Modi', 'Finance', '2021-09-02', 54000.00, TRUE);

SELECT department, COUNT(*) as total FROM employees GROUP BY department;

SELECT department, AVG(salary) AS avg_salary FROM employees GROUP BY department;

SELECT department, MAX(SALARY) AS max_salary FROM employees GROUP BY department;

SELECT department, MIN(salary) AS min_salary FROM employees GROUP BY department;

-- Using GROUP BY with Multiple Columns
-- You can group by more than one column to get more detailed groupings.

SELECT department,is_active, AVG(salary) as avg_salary FROM employees GROUP BY department,is_active;

-- The HAVING Clause
-- Once you've grouped data using GROUP BY, you might want to filter the groups themselves based on the result of an aggregate function. This is where HAVING comes in.

-- HAVING is like WHERE, but it works after the grouping is done.

SELECT department,is_active, AVG(salary) AS avg_salary FROM employees GROUP BY department,is_active HAVING avg_salary > 50000; 

SELECT department,is_active, AVG(salary) as avg_salary FROM employees GROUP BY department,is_active WITH ROLLUP;

SELECT department,is_active, SUM(salary) as TOTAL FROM employees GROUP BY department,is_active WITH ROLLUP;
