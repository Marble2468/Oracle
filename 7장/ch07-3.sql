WITH basis AS (
    SELECT TRUNC((TO_CHAR(SYSDATE, 'YYYY') - c.cust_year_of_birth) / 10) * 10 AS age_seg,
           s.amount_sold
      FROM sales s,
           customers c
     WHERE s.cust_id     = c.cust_id
       AND s.sales_month = '200112'
)
SELECT age_seg || '대'    AS 연령대,
       SUM(amount_sold)  AS 매출금액
  FROM basis
 GROUP BY age_seg
 ORDER BY age_seg;
