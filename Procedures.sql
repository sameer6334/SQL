SELECT * FROM employees;
SELECT first_name FROM employees;

DELIMITER //
CREATE PROCEDURE list_employees()

BEGIN
SELECT * FROM employees;
SELECT first_name FROM employees;
END//

DELIMITER ;

CALL list_employees()

DELIMITER //

CREATE PROCEDURE get_employee_by_id(IN emp_id INT)

BEGIN
SELECT * FROM employees Where EMPLOYEE_ID = emp_id;
END//

DELIMITER ;

CALL get_employee_by_id(3);

DROP PROCEDURE get_employee_by_id;