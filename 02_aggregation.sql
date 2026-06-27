-- ============================================================
--  Tier II — Aggregation: GROUP BY & HAVING
-- ============================================================
USE sp500;

-- Q5 · How many companies are in each sector? Busiest first.
SELECT Sector, COUNT(*) AS company_count
FROM companies
GROUP BY Sector
ORDER BY company_count DESC;

-- Q6 · Average revenue growth within each sector, best to worst.
SELECT Sector, ROUND(AVG(Revenuegrowth), 3) AS avg_growth
FROM companies
GROUP BY Sector
ORDER BY avg_growth DESC;

-- Q7 · Total market cap and total headcount per sector.
SELECT Sector,
       SUM(Marketcap)         AS total_cap,
       SUM(Fulltimeemployees) AS total_staff
FROM companies
GROUP BY Sector
ORDER BY total_cap DESC;

-- Q8 · Industries with more than 5 companies AND an average
--      share price above $200. (Filtering on aggregates -> HAVING.)
SELECT Industry,
       COUNT(*)                    AS company_count,
       ROUND(AVG(Currentprice), 2) AS avg_price
FROM companies
GROUP BY Industry
HAVING COUNT(*) > 5
   AND AVG(Currentprice) > 200
ORDER BY avg_price DESC;
