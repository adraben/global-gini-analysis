# Project Dependencies

## R Environment

The reconstructed final analysis was successfully rendered to HTML using RStudio on macOS with the following package versions.

| Package | Tested Version |
|---|---|
| tidyverse | 2.0.0 |
| tidymodels | 1.5.0 |
| discrim | 1.1.0 |
| janitor | 2.2.1 |
| skimr | 2.2.2 |
| scales | 1.4.0 |
| knitr | 1.51 |
| rmarkdown | 2.31 |
| glmnet | 5.0 |
| pls | 2.9.0 |
| kknn | 1.4.1 |
| ranger | 0.18.0 |
| xgboost | 3.2.1.1 |
| kernlab | 0.9.33 |
| nnet | 7.3.20 |
| rpart | 4.1.27 |
| MASS | 7.3.65 |
| maps | 3.4.4 |

## Installation

From the repository's root directory, run the following command in R:

`source("install_packages.R")`

The installation script installs missing dependencies from CRAN. It does not pin packages to the versions listed above.

## Reproducibility

Differences in package versions, random number generation, and reconstructed model-tuning configurations may affect the results of the statistical learning models. The original submitted research report is preserved separately from the reconstructed analysis.