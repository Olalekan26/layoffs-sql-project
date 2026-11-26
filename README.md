# Layoffs Data Analysis (SQL, MySQL)

**Goal:** Clean a public dataset of company layoffs and find out who was affected, where, and when.

**Tools:** MySQL Workbench. SQL (Structured Query Language) skills used: `GROUP BY`, `ORDER BY`, aggregate functions (`SUM`, `MAX`, `MIN`), CTEs (Common Table Expressions), and window functions (`SUM() OVER`, `DENSE_RANK() OVER`).

**Data:** 11 March 2020 to 6 March 2023. Columns: company, location, industry, total_laid_off, percentage_laid_off, date, stage, country, funds_raised_millions.

## 1. Data cleaning
- Worked on a copy of the raw table (`layoffs_staging2`) so the original data stayed safe.
- Removed duplicate rows and deleted rows where both `total_laid_off` and `percentage_laid_off` were missing. The clean table has **1,995 rows**.
- Dropped the helper column (`row_num`) that was used to find duplicates.

## 2. Key findings
- **Total:** 383,659 layoffs recorded.
- **By year:** 2020: 80,998. 2021: 15,823. 2022: 160,661. 2023: 125,677 (only about 2 months of data).
- **Biggest months:** January 2023 (84,714), November 2022 (53,451), February 2023 (36,493). April and May 2020 follow (26,710 and 25,804), which fits the first COVID-19 shock.
- **Biggest companies (total):** Amazon 18,150, Google 12,000, Meta 11,000, Salesforce 10,090, Microsoft 10,000.
- **Top companies each year:**
  - 2020: Uber (7,525), Booking.com (4,375), Groupon (2,800)
  - 2021: Bytedance (3,600), Katerra (2,434), Zillow (2,000)
  - 2022: Meta (11,000), Amazon (10,150), Cisco (4,100)
  - 2023: Google (12,000), Microsoft (10,000), Ericsson (8,500)
- **By industry:** Consumer (45,182), Retail (43,613) and Other (36,289) lead.
- **By country:** The United States accounts for 256,559 layoffs, about two thirds of the total. India is second with 35,993.
- **Shutdowns:** 116 companies laid off 100% of their staff. Several had raised over $1 billion, such as Britishvolt, Quibi, Katerra and BlockFi.
- **Pattern:** 2020 layoffs were led by travel and ride companies. By 2022 and 2023 the leaders were large tech companies.

## 3. Limits of the data
- Many rows have no `total_laid_off`, so totals are for rows where the number is known.
- 2020 and 2023 are partial years, so years cannot be compared fairly.
- Industry labels are broad ("Other" is a large catch-all).
- The data shows who was laid off and when, but not why.

## 4. Files
- `layoffs_project.sql`: all cleaning and analysis queries.
