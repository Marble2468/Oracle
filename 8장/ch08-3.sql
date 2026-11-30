DECLARE
    vn_max_empno  employees.employee_id%TYPE;
BEGIN
    SELECT MAX(employee_id)
      INTO vn_max_empno
      FROM employees;

    INSERT INTO employees (employee_id, emp_name, email, hire_date, department_id)
    VALUES (vn_max_empno + 1, 'Harrison Ford', 'HARRIS', SYSDATE, 50);

    COMMIT;
END;
/
