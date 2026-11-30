CREATE OR REPLACE FUNCTION my_initcap (ps_string IN VARCHAR2)
    RETURN VARCHAR2
IS
    vs_return  VARCHAR2(4000);
    vs_char    VARCHAR2(10);
    vs_prev    VARCHAR2(10) := ' ';
BEGIN
    FOR i IN 1 .. NVL(LENGTH(ps_string), 0)
    LOOP
        vs_char := SUBSTR(ps_string, i, 1);

        IF vs_prev = ' ' THEN
            vs_return := vs_return || UPPER(vs_char);
        ELSE
            vs_return := vs_return || LOWER(vs_char);
        END IF;

        vs_prev := vs_char;
    END LOOP;

    RETURN vs_return;
END;
/

SELECT my_initcap('hello oracle world') AS my_initcap,
       INITCAP('hello oracle world')    AS initcap
  FROM dual;
