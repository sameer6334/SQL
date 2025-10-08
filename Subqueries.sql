-- Subqueries in MySQL
-- A subquery is a query nested inside another SQL query.
-- It helps you perform complex filtering, calculations, or temporary data shaping by breaking down the logic into smaller steps.

-- You can use subqueries in SELECT, FROM, or WHERE clauses.

SELECT * FROM employees;

SELECT first_name,last_name,salary FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);

SELECT first_name,last_name,salary FROM employees e
WHERE salary > (SELECT AVG(salary) FROM employees WHERE department = e.department);

SELECT first_name,last_name,salary FROM employees e
WHERE SALARY > (SELECT MAX(SALARY) FROM employees WHERE department = e.department) ; 