# Bangladesh Health Trends vs South Asian Neighbours (2000–2023)

How have health outcomes in Bangladesh changed compared with India, Nepal, Pakistan and Sri Lanka?

![Dashboard](outputs/dashboard.png)

## Key results

| Country | Life expectancy gain (years) | Under-5 mortality fall (%) | Maternal mortality fall (%) | Health spending, % of GDP (2023) | Health spending per person, US$ (2023) | GDP per person, US$ (2023) |
|---|---|---|---|---|---|---|
| Bangladesh | 12.6 | 64.2 | 78.0 | 2.17 | 53.5 | 2551 |
| India | 9.3 | 69.5 | 77.9 | 3.34 | 84.7 | 2442 |
| Nepal | 7.7 | 66.8 | 70.4 | 6.16 | 84.0 | 1382 |
| Sri Lanka | 6.3 | 62.6 | 53.8 | 3.68 | 134.2 | 3815 |
| Pakistan | 5.7 | 46.4 | 63.0 | 2.52 | 30.5 | 1362 |

Changes compare 2000 with 2023. US$ values are current prices, not adjusted for inflation.

- Bangladesh had the largest life expectancy gain: 62.0 to 74.7 years.
- Its maternal mortality fell from 523 to 115 per 100,000 live births, a percentage fall almost equal to India's.
- Its under-5 mortality fell from 85.5 to 30.6 per 1,000 live births, but in 2023 it was still higher than in Sri Lanka, Nepal and India.
- It had the lowest health spending as a share of GDP of the five countries in 2023.

## Data

Source: World Bank Open Data API, downloaded in December 2026.

| Indicator | Code |
|---|---|
| Life expectancy at birth | `SP.DYN.LE00.IN` |
| Under-5 mortality rate | `SH.DYN.MORT` |
| Maternal mortality ratio | `SH.STA.MMRT` |
| Health expenditure (% of GDP) | `SH.XPD.CHEX.GD.ZS` |
| Health expenditure per capita | `SH.XPD.CHEX.PC.CD` |
| GDP per capita | `NY.GDP.PCAP.CD` |

The dataset has 720 values (5 countries × 6 indicators × 24 years), with no missing values or duplicates.

## Method

1. **Download** the data with Python (`requests`).
2. **Check and clean** it with pandas: types, missing values, duplicates, value ranges and large yearly changes.
3. **Query** it with SQL (SQLite) to compare 2000 with 2023 (see queries.sql).
4. **Visualise** it in an interactive Plotly dashboard.

## Unusual values

22 year-on-year changes above 25% were flagged and kept in the data.

- Sri Lanka's under-5 mortality spikes in 2004 and 2009. UN estimates [add crisis deaths to the affected year](https://ourworldindata.org/grapher/global-health), and these years coincide with the tsunami and the end of the civil war.
- Maternal mortality rose in 2021 in several countries. WHO notes that [COVID-19 may have contributed](https://www.who.int/news-room/fact-sheets/detail/maternal-mortality) to the global rise that year.

## Limitations

- This is a descriptive comparison. It does not show what caused any change.
- Comparing two years hides what happened in between.
- The World Bank figures include modelled estimates and may be revised.

## Files

```
01_data_preparation.ipynb   full analysis
queries.sql                 SQL queries (SQLite)
requirements.txt            Python packages
data/                       raw and cleaned CSV files
outputs/                    summary table, dashboard (HTML and image)
```

## How to run

Open `01_data_preparation.ipynb` in Google Colab and choose **Runtime → Run all**. To use the interactive dashboard, download `outputs/dashboard.html` and open it in a browser. To run it on your own computer, install the packages with pip install -r requirements.txt.

## Author

Md Muyen Hasan Parvez, [github.com/MuyenHasan](https://github.com/MuyenHasan)
