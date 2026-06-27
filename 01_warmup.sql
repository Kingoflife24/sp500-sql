-- ============================================================
--  Tier I — Warm-up: filtering & sorting
--  Single-table SELECTs on `companies`.
-- ============================================================
USE sp500;

-- Q1 · Name, share price and market cap of every Technology
--      company, largest market cap first.
SELECT Shortname, Currentprice, Marketcap
FROM companies
WHERE Sector = 'Technology'
ORDER BY Marketcap DESC;

-- Q2 · The ten most valuable companies in the index by market cap.
SELECT Shortname, Marketcap
FROM companies
ORDER BY Marketcap DESC
LIMIT 10;

-- Q3 · Companies headquartered in California (CA) with more than
--      50,000 full-time employees.
SELECT Shortname, City, State, Fulltimeemployees
FROM companies
WHERE State = 'CA'
  AND Fulltimeemployees > 50000
ORDER BY Fulltimeemployees DESC;

-- Q4 · The 15 fastest-growing companies by revenue growth.
--      (Revenuegrowth is a fraction: 0.30 = 30%.)
SELECT Shortname, Revenuegrowth
FROM companies
ORDER BY Revenuegrowth DESC
LIMIT 15;
