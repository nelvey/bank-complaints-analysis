-- 1. Axos complaints per year
SELECT year("Date received") AS yr, COUNT(*) AS complaints
FROM complaints
WHERE Company ILIKE '%axos%'
GROUP BY yr ORDER BY yr;

-- 2. Top issues for Axos
SELECT Product, Issue, COUNT(*) AS n
FROM complaints
WHERE Company ILIKE '%axos%'
GROUP BY Product, Issue ORDER BY n DESC LIMIT 10;

-- 3. Late-response rate, companies with 1000+ complaints
SELECT Company,
       COUNT(*) AS complaints,
       ROUND(100.0 * SUM(CASE WHEN "Timely response?" = 'No' THEN 1 ELSE 0 END) / COUNT(*), 2) AS pct_late
FROM complaints
GROUP BY Company
HAVING COUNT(*) >= 1000
ORDER BY pct_late DESC LIMIT 15;
