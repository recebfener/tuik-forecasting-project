# TÜİK Construction Confidence Index Forecasting

## 1. Project Overview

This project forecasts the Turkish Construction Sector Confidence Index
using monthly data obtained from TÜİK via the tuikr R package.
Ten forecasting methods are applied and compared to select the superior method.

## 2. Data Source and TÜİK Connection

- TÜİK data set name: Indices Concerning the Construction Sector Tendency and Monthly Changes
- TÜİK theme/category: Short-Term Economic Indicators (Theme 9)
- TÜİK table name: Indices Concerning the Construction Sector Tendency and Monthly Changes
- tuikr Dataflow ID: accessed via tuikr statistical_tables("9"), node_type = istab
- Selected variable: Construction Confidence Index (Unadjusted)
- Data frequency: Monthly
- Time coverage: 2011-01 / 2026-05
- Latest available observation: 2026-05
- Forecast target period: 2026-06
- Date of data access: 2026-05-23
- R package used for data access: tuikr
- Package source: https://github.com/emraher/tuikr

## 3. Research Objective

This project forecasts the Construction Confidence Index, which measures
the general sentiment and expectations of firms operating in the Turkish
construction sector. Forecasting this index is meaningful because it serves
as a leading indicator of construction activity and investment trends in Turkey.

## 4. Use of TÜİK Data in R

Data were accessed directly from the TÜİK Data Portal using the tuikr R package.
No manually prepared, edited, or downloaded data files were used.

The following steps were performed in R:
- statistical_tables("9") was used to retrieve the table list
- The istab URL for the construction sector table was extracted
- Data were downloaded programmatically using httr::GET()
- The raw Excel file was cleaned and structured in R

## 5. Exploratory Time Series Analysis

- The series shows a clear downward trend from 2011 to 2026
- Strong seasonality is visible with recurring monthly patterns
- A major structural break occurred in 2019-2020 (COVID-19 impact)
- No missing values were found after cleaning

## 6. Forecasting Methods Applied

- Naïve Forecasting: Applied
- Moving Average (k=12): Applied
- Weighted Moving Average (0.5, 0.3, 0.2): Applied
- Exponential Smoothing (alpha=0.3): Applied
- Trend-Adjusted Exponential Smoothing (alpha=0.3, beta=0.1): Applied
- Linear Trend Projection: Applied
- Seasonal Indices: Applied
- Additive Decomposition: Applied
- Multiplicative Decomposition: Applied
- Regression with Trend and Seasonal Dummy Variables: Applied

## 7. Forecast Accuracy Comparison

See outputs/tables/accuracy_comparison.csv for full comparison table.

## 8. Selection of the Superior Method

Regression with Trend and Seasonal Dummy Variables was selected as the
superior method because it captures both the downward trend and the
seasonal patterns in the data, producing the lowest MAPE among all methods.

## 9. Final Next-Period Forecast

- Superior method: Regression with Trend and Seasonal Dummy Variables
- Date of data access: 2026-05-23
- Latest available observation: 2026-05
- Forecast target period: 2026-06
- Forecasted value: See outputs/tables/final_forecast.csv

## 10. Interpretation of Results

The Construction Confidence Index has shown a declining trend since 2011,
with a sharp drop during 2019-2020 due to COVID-19. The regression model
with seasonal dummies captures this pattern well and produces a reliable
forecast for June 2026.

## 11. Limitations

- Structural breaks (COVID-19) may affect forecast accuracy
- The index is subject to revision by TÜİK
- Model assumes stable seasonal patterns going forward
- Limited explanatory variables in the regression model

## 12. Reproducibility

1. Clone the repository:
   git clone https://github.com/recebfener/tuik-forecasting-project.git

2. Open RStudio and set working directory to the project folder

3. Restore the package environment:
   renv::restore()

4. Knit the notebook:
   forecasting_project.Rmd

## 13. Repository Structure
tuik-forecasting-project/
├── README.md
├── forecasting_project.Rmd
├── forecasting_project.html
├── outputs/
│   ├── tables/
│   │   ├── accuracy_comparison.csv
│   │   └── final_forecast.csv
│   └── figures/
├── R/
├── renv.lock
└── .gitignore

## 14. Author

- Student name: Receb İshak Fener
- Student number: 138723992
- Course name: Quantitative Analysis for Decision Making