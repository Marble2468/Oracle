WITH basis AS (
    SELECT s.sales_month,
           r.country_region,
           SUM(s.amount_sold) AS amt
      FROM sales s,
           customers c,
           countries r
     WHERE s.cust_id    = c.cust_id
       AND c.country_id = r.country_id
     GROUP BY s.sales_month, r.country_region
),
ranked AS (
    SELECT sales_month,
           country_region,
           amt,
           RANK() OVER (PARTITION BY sales_month ORDER BY amt) AS rnk
      FROM basis
)
SELECT sales_month    AS 매출월,
       country_region AS "지역(대륙)",
       amt            AS 매출금액
  FROM ranked
 WHERE rnk = 1
 ORDER BY sales_month;
