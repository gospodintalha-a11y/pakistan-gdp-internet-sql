-- Pakistan: GDP per capita (current US$) and internet use (% of population)
-- Run against Pakistangdp.db (SQLite 3.25 or later).
-- Changes compare each year with the previous year that has both values;
-- years_since_previous shows when that is more than one year back.
WITH joined AS (
    SELECT g.year,
           g.gdp_per_capita_current_usd    AS gdp,
           i.internet_users_pct_population AS internet_pct
    FROM pakistan_gdp_per_capita_2000_2025 AS g
    JOIN pakistan_internet_use_2000_2024 AS i
      ON g.year = i.year AND g.country = i.country
    WHERE g.gdp_per_capita_current_usd IS NOT NULL
      AND i.internet_users_pct_population IS NOT NULL
),
changes AS (
    SELECT *,
           LAG(year)         OVER (ORDER BY year) AS previous_year,
           LAG(gdp)          OVER (ORDER BY year) AS previous_gdp,
           LAG(internet_pct) OVER (ORDER BY year) AS previous_internet
    FROM joined
)
SELECT year,
       ROUND(gdp, 2)                              AS gdp_per_capita_usd,
       ROUND(internet_pct, 2)                     AS internet_users_pct,
       year - previous_year                       AS years_since_previous,
       ROUND(gdp - previous_gdp, 2)               AS gdp_change_usd,
       ROUND(internet_pct - previous_internet, 2) AS internet_change_percentage_points
FROM changes
ORDER BY year;
