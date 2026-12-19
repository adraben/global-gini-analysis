# Where Inequality Lives
# STOR 320 - UNC-Chapel Hill
# Install required project dependencies

packages <- c(
  "tidyverse",
  "tidymodels",
  "discrim",
  "janitor",
  "skimr",
  "scales",
  "knitr",
  "rmarkdown",
  "glmnet",
  "pls",
  "kknn",
  "ranger",
  "xgboost",
  "kernlab",
  "nnet",
  "rpart",
  "MASS",
  "maps"
)

missing_packages <- setdiff(
  packages,
  rownames(installed.packages())
)

if (length(missing_packages) > 0) {
  install.packages(
    missing_packages,
    repos = "https://cloud.r-project.org"
  )
}

# Display installed package versions
data.frame(
  Package = packages,
  Version = sapply(
    packages,
    function(p) as.character(packageVersion(p))
  ),
  row.names = NULL
)