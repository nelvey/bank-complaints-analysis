WITH t AS (
  SELECT Company,
         COUNT(*) AS complaints,
         ROUND(100.0 * SUM(CASE WHEN "Timely response?" = 'No' THEN 1 ELSE 0 END) / COUNT(*), 2) AS pct_late,
         ROUND(100.0 * SUM(CASE WHEN "Company response to consumer" ILIKE '%relief%'
                                 AND "Company response to consumer" NOT ILIKE '%without relief%' THEN 1 ELSE 0 END) / COUNT(*), 2) AS pct_relief
  FROM complaints
  WHERE Product = 'Checking or savings account'
    AND "Date received" >= DATE '2023-01-01'
  GROUP BY Company
  HAVING COUNT(*) >= 200
), ranked AS (
  SELECT *, RANK() OVER (ORDER BY pct_late DESC) AS late_rank FROM t
)
SELECT * FROM ranked
WHERE late_rank <= 10 OR Company ILIKE '%axos%'
ORDER BY late_rank;
