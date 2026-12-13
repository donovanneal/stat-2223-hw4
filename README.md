# Used Car Prices Analysis (`STAT 2223` — Homework 4)

An exploratory and regression-based statistical analysis in R examining how vehicle mileage, age, and transmission type are associated with used car prices across a simulated dataset of 120 observations.

## Research Question
How are **mileage**, **vehicle age**, and **automatic transmission** associated with **used car price**?

## Dataset & Variables
* **Dataset:** `data/used_car_prices.csv` ($n = 120$ simulated observations)
* **Variables:**
  * `PriceK` ($Y$): Used car price (in thousands of dollars)
  * `Mileage10K` ($X$): Odometer mileage (in ten-thousands of miles)
  * `AgeYears` ($Z$): Vehicle age (in years)
  * `Automatic` ($D$): Transmission type indicator (`1` = automatic, `0` = manual)

## Methodology & Summary of Findings

### 1. Descriptive Statistics & Visualization
* **Summary Statistics (`PriceK`):** Mean $= \$13.626\text{k}$, Median $= \$13.500\text{k}$, Standard Deviation $= \$10.793\text{k}$ ($n = 120$).
* **Distribution & Trend:** The distribution of `PriceK` is unimodal and approximately symmetric. A scatterplot of `PriceK` vs. `Mileage10K` shows a moderately strong negative linear relationship.

### 2. Confidence Interval & Hypothesis Testing
* **95% One-Sample $t$ Confidence Interval:** $(\$11.675\text{k}, \$15.577\text{k})$ for the true population mean used car price ($t = 13.829$, $\text{df} = 119$, $p < 2.2 \times 10^{-16}$).
* **Welch Two-Sample $t$ Test (`PriceK` by `Automatic`):** Comparing manual ($\bar{y}_0 = \$14.906\text{k}$) vs. automatic ($\bar{y}_1 = \$12.428\text{k}$) vehicles yields $t = 1.269$ ($\text{df} = 115.45$, $p = 0.2068$). At $\alpha = 0.05$, we fail to reject $H_0$; there is no statistically significant difference in unadjusted mean prices between transmission types.

### 3. Simple Linear Regression (`PriceK ~ Mileage10K`)
$$\widehat{\text{PriceK}} = 31.555 - 2.027(\text{Mileage10K})$$
* Each additional $10,000\text{ miles}$ is associated with an average price decrease of $\$2.027\text{k}$ ($t = -16.06$, $p < 2 \times 10^{-16}$).
* **Model Fit:** $R^2 = 0.6861$ ($68.61\%$ of price variation explained by mileage alone).

### 4. Multiple Linear Regression (`PriceK ~ Mileage10K + AgeYears + Automatic`)
$$\widehat{\text{PriceK}} = 39.308 - 1.836(\text{Mileage10K}) - 1.155(\text{AgeYears}) - 4.090(\text{Automatic})$$
* Holding other predictors constant, every $10,000\text{ miles}$ decreases predicted price by $\$1.836\text{k}$, each additional year of age decreases predicted price by $\$1.155\text{k}$, and automatic vehicles sell for $\$4.090\text{k}$ less on average than manual vehicles.
* **Model Fit:** $R^2 = 0.8244$, Adjusted $R^2 = 0.8198$, $F(3, 116) = 181.5$ ($p < 2.2 \times 10^{-16}$).

### 5. Interaction Model (`PriceK ~ Mileage10K * Automatic + AgeYears`)
$$\widehat{\text{PriceK}} = 35.942 - 1.440(\text{Mileage10K}) - 1.192(\text{AgeYears}) + 3.113(\text{Automatic}) - 0.816(\text{Mileage10K} \times \text{Automatic})$$
* **Manual ($D = 0$):** Mileage slope $= -\$1.440\text{k}$ per $10,000\text{ miles}$ (baseline intercept $= \$35.942\text{k}$).
* **Automatic ($D = 1$):** Mileage slope $= -\$2.257\text{k}$ per $10,000\text{ miles}$ (baseline intercept $= \$39.055\text{k}$).
* The interaction term is statistically significant ($t = -4.626$, $\text{df} = 115$, $p = 9.84 \times 10^{-6}$), indicating that automatic vehicles depreciate $\$0.816\text{k}$ faster per $10,000\text{ miles}$ than manual vehicles ($R^2 = 0.8519$, Adjusted $R^2 = 0.8468$).

## Repository Structure
```text
├── data/
│   └── used_car_prices.csv   # Simulated dataset (n = 120)
├── scripts/
│   └── hw4.R                 # R script for summary stats, plots, and models
├── hw4.pdf                   # Final written report
└── README.md                 # Project overview and summary
