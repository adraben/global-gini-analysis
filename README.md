# Where Inequality Lives: Predicting the Gini Index Across Countries

**UNC–Chapel Hill | STOR 320: Introduction to Data Science | Fall 2026**

A statistical learning and machine learning research project investigating the economic, political, and geographic predictors of global income inequality.

## Project Overview

Income inequality remains a significant challenge for governments, policymakers, and international development organizations. This project investigates whether national economic and political characteristics can reliably predict income inequality across countries.

Our analysis addresses two primary research questions:

1. Which socioeconomic and geographic characteristics best predict a country's Gini index?
2. Can statistical learning models identify countries experiencing high income inequality, and does the relationship between taxation and inequality vary across income tiers?

## Key Findings

| Metric | Original Research Result |
|---|---:|
| Countries analyzed | 132 |
| Country-year observations | 1,188 |
| Regression models evaluated | 15 |
| Classification models evaluated | 13 |
| Best regression RMSE | 5.85 |
| Reduction in RMSE versus baseline | 31.8% |
| Best classification accuracy | 86% |
| Best test ROC-AUC | 0.93 |

Geographic information emerged as a particularly important predictor of income inequality. Simpler statistical models remained competitive with more complex machine learning algorithms, while the interaction between taxation and income tier provided limited additional predictive value after accounting for continent.

## Dataset

The project uses the [GapMinder – Income Inequality dataset](https://www.kaggle.com/datasets/psterk/income-inequality), covering economic, demographic, and political indicators across multiple countries.

Key variables include:

- Gini index
- Income per person (PPP)
- Tax revenue as a percentage of GDP
- Investment as a percentage of GDP
- Democracy index
- Continent

Following data quality assessment, cleaning, and feature engineering, the analytical dataset contained 1,188 observations across 132 countries spanning 2006–2016.

## Methodology

### Data Preparation

- Exploratory data analysis and data quality assessment
- Missing-value treatment and invalid-observation removal
- Log transformation of income per person
- Categorical encoding and feature engineering

### Model Development

- Ordinary least squares regression
- Ridge, lasso, and elastic net regression
- Principal component and partial least squares regression
- Logistic regression
- Linear and quadratic discriminant analysis
- Decision trees, bagging, random forests, and gradient boosting
- Support vector machines
- K-nearest neighbors
- Neural networks

### Model Validation

To reduce information leakage between observations of the same country, the analysis used a country-grouped training and testing split.

- Training: 102 countries, 945 observations
- Testing: 30 countries, 243 observations
- Country-grouped 10-fold cross-validation
- Regression evaluation: RMSE, MAE, and R²
- Classification evaluation: accuracy, sensitivity, specificity, and ROC-AUC

## Results

### Regression Performance

![Regression model performance](figures/regression_performance.png)

Boosted trees achieved the lowest test RMSE in the original submitted analysis, improving upon the naive training-mean benchmark by approximately 32%. Regularized linear models performed competitively, demonstrating that additional model complexity does not necessarily improve predictions substantially.

### Classification Performance

![Classification model performance](figures/classification_performance.png)

Linear discriminant analysis and linear SVM achieved approximately 86% classification accuracy on held-out observations. K-nearest neighbors achieved the highest test ROC-AUC of 0.93.

### Taxation and Income Inequality

![Tax-income interaction analysis](figures/tax_income_interactions.png)

Neither tax-by-income interaction coefficient was statistically significant at the 5% level after accounting for continent. The interaction provided limited improvement in out-of-sample classification performance.

These findings describe predictive relationships and statistical associations rather than causal effects.

## Research Deliverables

- [Final Research Paper](reports/index.html)
- [Final Research Presentation](reports/final_presentation.pdf)
- [Exploratory Data Analysis Report](reports/exploratory_analysis.html)
- [Exploratory Analysis Source Code](analysis/exploratory_analysis.Rmd)
- [Reconstructed Final Analysis Source Code](analysis/final_analysis.Rmd)

## Technologies

R · RMarkdown · RStudio · Tidyverse · Tidymodels · ggplot2 · glmnet · XGBoost · Ranger

## Repository Structure

| Directory / File | Description |
|---|---|
| `analysis/` | RMarkdown source files |
| `reports/` | Original submitted research deliverables |
| `figures/` | Visualizations based on original research results |
| `data/` | Dataset access instructions |
| `install_packages.R` | R package installation script |
| `DEPENDENCIES.md` | Tested package versions |

## Reproducing the Analysis

1. Clone or download this repository.
2. Obtain the dataset using the instructions in `data/README.md`.
3. Open RStudio with the repository as the working directory.
4. Run `source("install_packages.R")`.
5. Open the desired RMarkdown file in the `analysis/` directory.
6. Knit the document to HTML.

### Reproducibility Note

The original submitted research reports and presentation are preserved separately from the executable source files.

The final analysis source was reconstructed from an earlier version of the team's RMarkdown and the original submitted report, with AI-assisted code reconstruction. Both analysis files have been successfully rendered to HTML. Some reconstructed model specifications and tuning configurations differ from the original, resulting in differences in certain model-performance metrics.

The headline findings and visualizations in this README refer to the original submitted research.

## Project Team

- Audrey Drabenstott
- Aarush Kothapalli
- Tatum Mellor
- Yuqi Shu

### My Contribution — Audrey Drabenstott

- Authored the findings and analysis for the first research question in the final paper
- Developed and explored key research questions during exploratory data analysis (EDA)
- Served as the team's Orator, presenting findings on income inequality and examining disparities across geographic regions

## Limitations

- The dataset covers historical observations through 2016.
- The number of independent countries limits model generalizability.
- Geographic indicators may capture unobserved institutional and socioeconomic differences.
- Observational relationships do not establish causality.

## Data Attribution

The underlying third-party dataset is not redistributed in this repository. See `data/README.md` for source attribution and dataset access information.

Completed as part of STOR 320 at the University of North Carolina at Chapel Hill.

## Authorship Note

This GitHub repository was originally created by Aarush Kothapalli and has been recreated on this page with their permission.
