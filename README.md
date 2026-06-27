# Querying the S&P 500

A learn-by-doing SQL project. I loaded a dataset of every S&P 500 company into a
single MySQL table and used it to practice SQL end to end — from basic filtering
all the way up to window functions and CTEs.

> **Stack:** MySQL 8.0 · **Data:** ~500 companies, 16 columns, one table.

---

## Why I built this

After finishing a MySQL course I wanted a project that was mine, not a tutorial
follow-along. So I took a real public dataset, came up with twelve questions a
financial analyst might actually ask, and answered each one in SQL — building the
difficulty up deliberately so I'd practice every major clause along the way.

---

## Repo structure

```
sp500-sql/
├── README.md
├── schema.sql                  CREATE DATABASE + companies table
├── data/
│   └── sp500_companies.csv     the source data
└── queries/
    ├── 01_warmup.sql           Tier I  — filtering & sorting
    ├── 02_aggregation.sql      Tier II — GROUP BY & HAVING
    └── 03_analysis.sql         Tier III — subqueries, windows, CTEs
```

---

## The dataset

The data lives in `data/sp500_companies.csv`, loaded into a table called
`companies` (see `schema.sql`).

| Column | Type | Meaning |
| --- | --- | --- |
| `Symbol` | VARCHAR | Ticker symbol, e.g. `AAPL` — primary key |
| `Exchange` | VARCHAR | Listing exchange code |
| `Shortname` | VARCHAR | Short company name |
| `Longname` | VARCHAR | Full legal company name |
| `Sector` | VARCHAR | Broad sector, e.g. Technology |
| `Industry` | VARCHAR | Finer industry within the sector |
| `Currentprice` | DECIMAL | Latest share price |
| `Marketcap` | BIGINT | Market capitalization in dollars |
| `Ebitda` | BIGINT | Earnings before interest, tax, depreciation & amortization |
| `Revenuegrowth` | DECIMAL | YoY revenue growth as a fraction (`0.061` = 6.1%) |
| `City` | VARCHAR | HQ city |
| `State` | VARCHAR | HQ state/region (empty for some non-US firms) |
| `Country` | VARCHAR | HQ country |
| `Fulltimeemployees` | INT | Headcount (empty for some rows) |
| `Longbusinesssummary` | TEXT | Paragraph describing the business |
| `Weight` | DOUBLE | Company's weight in the index (0–1) |

> **Note on nulls:** `State` and `Fulltimeemployees` are blank for some companies,
> so a few filters and `SUM`s intentionally skip those rows — a good reminder to
> think about `NULL` handling.

---

## How to run it

```bash
# 1 · create the database and the companies table
mysql -u root -p < schema.sql

# 2 · load the data
#     easiest: MySQL Workbench -> right-click companies ->
#     "Table Data Import Wizard" -> data/sp500_companies.csv
#     (or use the LOAD DATA statement at the bottom of schema.sql)

# 3 · confirm and start querying
mysql -u root -p sp500 -e "SELECT COUNT(*) FROM companies;"
```

---

## The questions

Twelve challenges on the single `companies` table, in three tiers.

### Tier I — Warm-up · `queries/01_warmup.sql`
1. Name, share price and market cap of every Technology company, largest first.
2. The ten most valuable companies by market cap.
3. California-headquartered companies with more than 50,000 employees.
4. The 15 fastest-growing companies by revenue growth.

### Tier II — Aggregation · `queries/02_aggregation.sql`
5. How many companies are in each sector?
6. Average revenue growth within each sector, best to worst.
7. Total market cap and headcount per sector.
8. Industries with more than 5 companies whose average price is above $200.

### Tier III — Analysis · `queries/03_analysis.sql`
9. Every company above the index-wide average market cap (subquery).
10. Rank companies by market cap within each sector (window function).
11. The single largest company in each sector (CTE + ranking).
12. Each company's share of its sector's total market cap (ratio-to-total).

---

## What I found

Across 502 companies totalling **$55.6 trillion** in market cap:

- **Technology dominates the index.** It's both the most crowded sector (82
  companies) and by far the most valuable — **$17.3T, about 31% of the entire
  index**. Adding Communication Services (14%) and Financial Services (13%) means
  just three sectors account for well over half of all market value.

- **The very top is remarkably concentrated.** The three largest companies —
  **Apple ($3.85T), NVIDIA ($3.30T) and Microsoft ($3.25T)** — are each worth more
  than entire sectors like Energy ($1.6T), Utilities ($1.3T) or Real Estate ($1.1T).

- **Growth and size don't live in the same place.** The fastest-growing sectors on
  average are **Financial Services (+12.3%) and Technology (+11.6%)**, while the
  steadiest giants — **Energy (+0.8%) and Consumer Defensive (+1.0%)** — barely
  grew. The single fastest grower was **Smurfit WestRock (+163%)**.

- **Market cap is not headcount.** The biggest employers are retailers and
  services firms — **Walmart (2.1M employees), Amazon (1.55M), Accenture (774k)** —
  yet NVIDIA reaches a $3.3T valuation with roughly **30,000 employees**. Value per
  worker varies enormously by sector.

---

## What I learned

- `GROUP BY` with `HAVING` to filter groups (vs. row filtering with `WHERE`).
- Subqueries to compare a row against a whole-table aggregate.
- Window functions — `RANK() OVER (PARTITION BY …)` and ratio-to-total with
  `SUM(…) OVER (…)` — and how they differ from `GROUP BY`.
- Structuring multi-step logic with CTEs (`WITH …`).
- Handling real, messy data: nulls, mixed types and inconsistent text values.

---

## License

MIT — data belongs to its original source; this repo is my own SQL work.

---

Built by [@Kingoflife24](https://github.com/Kingoflife24) · my first hands-on SQL project after completing a MySQL course.
