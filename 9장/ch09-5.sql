CREATE OR REPLACE PROCEDURE my_new_job_proc2
    ( p_job_id     IN jobs.job_id%TYPE,
      p_job_title  IN jobs.job_title%TYPE,
      p_min_sal    IN jobs.min_salary%TYPE,
      p_max_sal    IN jobs.max_salary%TYPE )
IS
BEGIN
    MERGE INTO jobs a
    USING (SELECT p_job_id AS job_id
             FROM dual) b
       ON (a.job_id = b.job_id)
     WHEN MATCHED THEN
          UPDATE SET a.job_title   = p_job_title,
                     a.min_salary  = p_min_sal,
                     a.max_salary  = p_max_sal,
                     a.update_date = SYSDATE
     WHEN NOT MATCHED THEN
          INSERT (a.job_id, a.job_title, a.min_salary, a.max_salary, a.create_date, a.update_date)
          VALUES (p_job_id, p_job_title, p_min_sal, p_max_sal, SYSDATE, SYSDATE);

    COMMIT;
END;
/
