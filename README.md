# Global Tech Layoffs Dashboard

An end-to-end data project: raw layoffs data cleaned in **MySQL**, then analyzed in an interactive **Power BI** dashboard. It covers tech layoffs from March 2020 to March 2023.

![Main Dashboard](images/dashboard.png)

## Key Findings

- **Half of all layoffs happened in under five months.** About 192K of 384K recorded layoffs fall between late October 2022 and early March 2023.
- **67% of layoffs were in the United States.**
- **53% came from post-IPO companies**, so public firms made the largest cuts.
- **2022 was the peak year**, with about 161K layoffs compared with 16K in 2021.
- **Amazon, Google and Meta** recorded the highest totals.

## Dataset

The cleaned table has 1,995 records from 1,628 companies in 51 countries. The raw data is the layoffs dataset from Alex The Analyst's MySQL series.

Some records have no layoff count, so the totals include reported figures only.

## Data Cleaning (MySQL)

The full script is in [`data_cleaning.sql`](data_cleaning.sql).

1. Created a staging table to keep the raw data unchanged.
2. Removed duplicates using `ROW_NUMBER()` with `PARTITION BY`.
3. Standardized company, industry and country names, and converted the date column from text to `DATE`.
4. Filled missing industries with a self join on company and location.
5. Deleted records with no layoff count and no percentage.

## Dashboard (Power BI)

- 18 DAX measures, including year-over-year change, rolling 12-month totals and company ranking
- KPI cards, layoffs trend, country map, funding stage breakdown and top 10 companies
- Slicers for year, country, industry and stage
- Drill-through page with company details, plus a custom tooltip

### Executive Summary
![Executive Summary](images/executive-summary.png)

### Company Details
![Company Details](images/company-details.png)

### Tooltip
![Tooltip](images/tooltip.png)

## Files

| File | Description |
|---|---|
| `data_cleaning.sql` | MySQL cleaning script |
| `Global_Tech_Layoffs_Dashboard.pbix` | Power BI report |
| `images/` | Dashboard screenshots |

## Author

Salah Hamed | [LinkedIn](https://linkedin.com/in/salah-hamed-analyst) | [Tableau Public](https://public.tableau.com/app/profile/salah.hamed/vizzes)
