-- Indexes in MySQL
-- An index in MySQL is a data structure that makes data retrieval faster—especially when you're using WHERE, JOIN, ORDER BY, or searching large tables.

-- Think of an index like the index in a book: instead of reading every page, MySQL uses the index to jump straight to the relevant row(s).

-- Why Use Indexes?
-- Speed up queries that search, filter, or sort data.
-- Improve performance for frequent lookups or joins.
-- Enhance scalability of your database over time.

USE sameerjoins;
SELECT * FROM employees WHERE department = 'HR';

CREATE INDEX idx ON employees(department);

CREATE INDEX idx_department_is_active ON employees(department,is_active);

select idx_department_is_active from employees;

drop index idx on employees;

SHOW INDEX FROM employees;