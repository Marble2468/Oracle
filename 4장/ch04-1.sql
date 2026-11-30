SELECT employee_id,
       emp_name,
       phone_number,
       '(02)' || SUBSTR(phone_number, INSTR(phone_number, '.') + 1) AS seoul_phone
  FROM employees;
