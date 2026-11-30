CREATE TABLE ch09_departments AS
SELECT department_id, department_name, parent_id
  FROM departments;

CREATE OR REPLACE PROCEDURE my_dept_manage_proc
    ( p_department_id    IN ch09_departments.department_id%TYPE,
      p_department_name  IN ch09_departments.department_name%TYPE,
      p_parent_id        IN ch09_departments.parent_id%TYPE,
      p_flag             IN VARCHAR2 )
IS
    vn_cnt  NUMBER := 0;
BEGIN
    IF UPPER(p_flag) = 'UPSERT' THEN
        MERGE INTO ch09_departments a
        USING (SELECT p_department_id AS department_id
                 FROM dual) b
           ON (a.department_id = b.department_id)
         WHEN MATCHED THEN
              UPDATE SET a.department_name = p_department_name,
                         a.parent_id       = p_parent_id
         WHEN NOT MATCHED THEN
              INSERT (a.department_id, a.department_name, a.parent_id)
              VALUES (p_department_id, p_department_name, p_parent_id);

    ELSIF UPPER(p_flag) = 'DELETE' THEN
        SELECT COUNT(*)
          INTO vn_cnt
          FROM employees
         WHERE department_id = p_department_id;

        IF vn_cnt > 0 THEN
            DBMS_OUTPUT.PUT_LINE('경고: ' || p_department_id || '번 부서에 사원이 ' || vn_cnt || '명 있어 삭제할 수 없습니다.');
            RETURN;
        END IF;

        DELETE ch09_departments
         WHERE department_id = p_department_id;
    END IF;

    COMMIT;
END;
/
