CREATE OR REPLACE FUNCTION my_last_day (ps_date IN VARCHAR2)
    RETURN VARCHAR2
IS
    vd_first  DATE;
BEGIN
    vd_first := TRUNC(TO_DATE(REPLACE(ps_date, '-', ''), 'YYYYMMDD'), 'MM');

    RETURN TO_CHAR(ADD_MONTHS(vd_first, 1) - 1, 'YYYYMMDD');
END;
/

SELECT my_last_day('20240215')   AS my_last_day,
       LAST_DAY(DATE '2024-02-15') AS last_day
  FROM dual;
