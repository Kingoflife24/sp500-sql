-- ============================================================
--  S&P 500 SQL — schema
--  Creates the database and the single `companies` table that
--  every query in this project runs against.
-- ============================================================

CREATE DATABASE IF NOT EXISTS sp500;
USE sp500;

DROP TABLE IF EXISTS companies;

CREATE TABLE companies (
    Symbol               VARCHAR(10)   NOT NULL,
    Exchange             VARCHAR(10),
    Shortname            VARCHAR(120),
    Longname             VARCHAR(200),
    Sector               VARCHAR(60),
    Industry             VARCHAR(100),
    Currentprice         DECIMAL(12,2),
    Marketcap            BIGINT,
    Ebitda               BIGINT,
    Revenuegrowth        DECIMAL(6,3),
    City                 VARCHAR(80),
    State                VARCHAR(60),
    Country              VARCHAR(60),
    Fulltimeemployees    INT,
    Longbusinesssummary  TEXT,
    Weight               DOUBLE,
    PRIMARY KEY (Symbol),
    INDEX idx_sector (Sector),
    INDEX idx_industry (Industry)
);

-- ------------------------------------------------------------
--  Loading the data
--  Option A — MySQL Workbench: right-click the table ->
--  "Table Data Import Wizard" and point it at
--  data/sp500_companies.csv
--
--  Option B — from a shell (server must allow LOAD DATA):
-- ------------------------------------------------------------
-- LOAD DATA INFILE 'sp500_companies.csv'
-- INTO TABLE companies
-- FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
-- LINES TERMINATED BY '\n'
-- IGNORE 1 ROWS;
