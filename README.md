# Pakistan GDP per capita and internet use

SQLite analysis of how GDP per capita and internet use changed in Pakistan since 2000.

## Files
| File | Contents |
|---|---|
| `pakistan_gdp_per_capita_2000_2025.csv` | GDP per capita, current US$, 2000-2025 |
| `pakistan_internet_use_2000_2024.csv` | Internet users, % of population, 2000-2024 |
| `Pakistangdp.db` | SQLite database built from the two CSV files |
| `analysis.sql` | Query joining both series and calculating changes |

## Run it
Open `Pakistangdp.db` in DB Browser for SQLite, load `analysis.sql` in the Execute SQL tab and run it.

## Method
The two tables are joined on year and country. Years missing either value are left out. `LAG` compares each remaining year with the one before it.

## Findings
21 years have both values: 2001-2020 and 2024.

| | 2001 | 2024 |
|---|---|---|
| GDP per capita (current US$) | $610 | $1,479 |
| Internet users (% of population) | 1.3% | 57.3% |

![GDP per capita](charts/gdp_per_capita.png)

![Internet use](charts/internet_use.png)

## Limitations
- Internet data is blank for 2000 and 2021-2023, so the 2024 change is measured against 2020.
- GDP is in current US$, so it is affected by inflation and exchange rates.
- Two trends rising together does not show that one caused the other.
