-- SQL queries for the Bangladesh health trends analysis (SQLite)
-- Table `health` is loaded from data/clean_health_wide.csv:
--   country, country_code, year, gdp_per_capita_usd, health_exp_pct_gdp,
--   health_exp_per_capita_usd, life_expectancy, maternal_mortality, under5_mortality

-- 1. Raw values for the start and end years
SELECT country, year, life_expectancy, under5_mortality, maternal_mortality
FROM health
WHERE year IN (2000, 2023)
ORDER BY country, year;

-- 2. Change from 2000 to 2023 for each country (result saved as outputs/summary_2000_2023.csv)
SELECT b.country,
  ROUND(b.life_expectancy - a.life_expectancy, 1) AS life_exp_gain_years,
  ROUND(100.0 * (a.under5_mortality - b.under5_mortality) / a.under5_mortality, 1) AS under5_fall_pct,
  ROUND(100.0 * (a.maternal_mortality - b.maternal_mortality) / a.maternal_mortality, 1) AS maternal_fall_pct,
  ROUND(b.health_exp_pct_gdp, 2) AS health_pct_gdp_2023,
  ROUND(b.health_exp_per_capita_usd, 1) AS health_per_capita_2023,
  ROUND(b.gdp_per_capita_usd, 0) AS gdp_per_capita_2023
FROM health a
JOIN health b ON a.country_code = b.country_code
WHERE a.year = 2000 AND b.year = 2023
ORDER BY life_exp_gain_years DESC;
