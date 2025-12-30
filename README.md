# Data Cleaning Project: Layoffs Dataset

## Overview
Cleaned and standardized a technology sector layoffs dataset containing 2,363 records across multiple countries. Focused on removing duplicates, standardizing formats, and handling missing data.

## Cleaning Operations

**Duplicate Removal**: Identified and deleted exact duplicates using `ROW_NUMBER()` window function.

**Standardization**:
- Trimmed whitespace from company names
- Standardized cryptocurrency entries (all variations → "Crypto Currency")
- Removed trailing periods from country names (e.g., "United States." → "United States")
- Converted dates from text (MM/DD/YYYY) to DATE data type

**Null Value Handling**:
- Converted empty strings to NULL in industry column
- Filled missing industry values by matching company + location combinations
- Removed incomplete records where both `total_laid_off` AND `percentage_laid_off` were NULL

**Cleanup**: Removed temporary helper columns.

## Cleaned Data Sample

| company | location | industry | total_laid_off | percentage_laid_off | date | stage | country | funds_raised_millions |
|---------|----------|----------|---|---|---|---|---|---|
| Atlassian | Sydney | Other | 500 | 0.05 | 3/6/2023 | Post-IPO | Australia | 210 |
| SiriusXM | New York City | Media | 475 | 0.08 | 3/6/2023 | Post-IPO | United States | 525 |
| Alerzo | Ibadan | Retail | 400 | NULL | 3/6/2023 | Series B | Nigeria | 16 |
| Embark Trucks | SF Bay Area | Transportation | 230 | 0.7 | 3/3/2023 | Post-IPO | United States | 317 |
| Airbnb | SF Bay Area | Software | 30 | NULL | 3/3/2023 | Post-IPO | United States | 6400 |

## Files
- `DataCleaningQ.sql` - SQL cleaning queries
- `layoffs.csv` - Cleaned dataset
