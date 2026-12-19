# Dataset Access and Attribution

## Data Source

- **Dataset:** GapMinder – Income Inequality
- **Publisher on Kaggle:** psterk
- **Source:** https://www.kaggle.com/datasets/psterk/income-inequality
- **Underlying data sources:** Gapminder, World Bank, and Economist Intelligence Unit

## Dataset Overview

The project examines economic, political, and geographic characteristics associated with income inequality across countries.

| Dataset characteristic | Value |
|---|---:|
| Original observations | 1,234 |
| Original countries | 138 |
| Cleaned observations | 1,188 |
| Cleaned countries | 132 |
| Analysis period | 2006–2016 |

## Obtaining the Data

1. Visit the original Kaggle dataset page linked above.
2. Review the applicable licensing and usage terms.
3. Download and extract the dataset.
4. Locate the CSV corresponding to the project dataset.
5. Place it in this directory using the following filename:

`combined_final_last_10_years copy.csv`

Both RMarkdown analysis files expect this filename. If the downloaded dataset differs from the original project input, additional preparation may be necessary.

## Data Processing

The RMarkdown source files contain the data cleaning, feature engineering, statistical analysis, and predictive modeling procedures.

Key preprocessing steps include:

- Removal of invalid placeholder Gini values.
- Treatment of invalid investment and taxation observations.
- Log transformation of income per person.
- Creation of income tiers and inequality classifications.
- Country-grouped training and testing splits.

## Licensing and Redistribution

The underlying dataset is not included in this repository because its redistribution permissions have not been independently established.

All rights to the original data remain with the respective data providers. Users are responsible for reviewing and complying with the applicable licensing terms before downloading, using, or redistributing the data.

The repository contains academic analysis, source code, and research outputs developed for STOR 320 at the University of North Carolina at Chapel Hill.