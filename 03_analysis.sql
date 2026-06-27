-- ============================================================
--  Tier III — Analysis: subqueries, window functions & CTEs
-- ============================================================
USE sp500;

-- Q9 · Every company whose market cap is above the index-wide
--      average. The inner SELECT is a scalar subquery.
SELECT Shortname, Marketcap
FROM companies
WHERE Marketcap > (SELECT AVG(Marketcap) FROM companies)
ORDER BY Marketcap DESC;

-- Q10 · Within each sector, rank companies by market cap.
--       Window function — every row is kept, no GROUP BY.
SELECT Sector, Shortname, Marketcap,
       RANK() OVER (PARTITION BY Sector ORDER BY Marketcap DESC) AS sector_rank
FROM companies;

-- Q11 · The single largest company in each sector.
--       Rank inside a CTE, then keep only rank 1.
WITH ranked AS (
    SELECT Sector, Shortname, Marketcap,
           RANK() OVER (PARTITION BY Sector ORDER BY Marketcap DESC) AS sector_rank
    FROM companies
)
SELECT Sector, Shortname, Marketcap
FROM ranked
WHERE sector_rank = 1
ORDER BY Marketcap DESC;

-- Q12 · Each company's share of its sector's total market cap.
--       SUM() used as a window aggregate (ratio-to-total).
SELECT Shortname, Sector, Marketcap,
       ROUND(100 * Marketcap / SUM(Marketcap) OVER (PARTITION BY Sector), 2) AS pct_of_sector
FROM companies
ORDER BY Sector, pct_of_sector DESC;
