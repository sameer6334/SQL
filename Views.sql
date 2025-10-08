use sameerjoins;
-- Views in MySQL
-- A View in MySQL is like a virtual table. It doesn’t store data by itself but instead shows data from one or more tables through a saved SQL query.

-- You can use a view just like a regular table: SELECT from it, filter it, join it, etc.

SELECT * FROM employees;
DROP VIEW sameer; 
CREATE VIEW sameer AS 
SELECT first_name,department,salary,ROUND(DATEDIFF(NOW(),hire_date)/365,1) as years FROM employees;
SELECT * FROM sameer;

SELECT * FROM sameer WHERE years>3;

-- Updating a View

CREATE OR REPLACE VIEW sameer AS SELECT first_name,last_name,department,salary,ROUND(DATEDIFF(NOW(),hire_date)/365,1) as years FROM employees;

SELECT * FROM sameer WHERE years>3;

