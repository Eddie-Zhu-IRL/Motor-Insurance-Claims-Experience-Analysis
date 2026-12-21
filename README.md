# Motor-Insurance-Claims-Experience-Analysis

## 1. Project Overview
This project develops an end-to-end motor insurance pricing analysis using PostgreSQL, Python and Power BI.

The dataset was sourced from Kaggle, under the IAA AI Assisted Hackathon 2026 challenge: *Create a pricing model for a novel market as well as a pricing tool that can be used by an Actuarial team.*

This project focuses on analyzing motor insurance claims experience, identifying relationships between policyholder and vehicle characteristics and claims risk, and estimating an indicative pure premium using frequency and severity modelling.

The project demonstrates an actuarial workflow covering **data preparation, exploratory analysis, Generalised Linear Models (GLMs), pure premium calculation and portfolio-level reporting.**

## 2. Dataset Source and Acknowledgement
Source: [Kaggle](https://www.kaggle.com/)

Challenge: IAA AI Assisted Hackathon 2026

The dataset provides motor insurance policy, customer and claims information used throughout the project.

The data was imported and organised in PostgreSQL before being prepared for statistical analysis in Python and portfolio reporting in Power BI.

Acknowledgement: Credit is given to the original Kaggle dataset contributors and the IAA AI Assisted Hackathon 2026 challenge organisers. Please refer to the original Kaggle dataset page for its licence, attribution requirements and any applicable usage restrictions.

## 3. Technology Stack
| Technology | Application |
| --- | --- |
| **PostgreSQL** | Data storage, transformation, SQL views and reconciliation |
| **Python** | Data analysis and statistical modelling |
|  - Pandas / NumPy | Data manipulation and calculations |
|  - Statsmodels | GLM estimation and statistical diagnostics |
|  - Matplotlib / Seaborn | Data visualization and model diagnostics |
|  - sqlalchemy | Database connectivity and data transfer between Python and SQL databases. |
| **Power BI** | Portfolio analysis and reporting |

## 4. Project Structure

Project Structure
```text
motor-insurance-pricing/
│
├── README.md
│
├── Output/
│   ├── columns.txt
│   └── top5_rows.txt
│   ├── dtypes.txt
│   └── duplicates.txt
│   ├── missing.txt
│   └── shape.txt
│   
├── Power BI/
│   ├── Motor_Portfolio_Overview.pbix (Large File, Not Uploaded)
│   └── Motor Portfolio Overview.pdf/
│
├── Python/
│   ├── 01_motor_frequency_glm.ipynb
│   ├── 02_motor_severity_glm.ipynb
│   └── 03_motor_pure_premium.ipynb
│
└── SQL/
    ├── core
    ├── analysis
    └── reporting
```

## 5. Data Preparation and SQL

PostgreSQL was used to organise the source data into four schemas:
- public: Imported source datasets.
- core: Structured and prepared insurance data.
- analysis: Analytical views and modelling datasets.
- reporting: Aggregated data and views for reporting.

Key datasets include policies_motor, customers and claims.

SQL views were developed to combine policy and claims information, calculate exposure and net premium, and prepare datasets for subsequent analysis.

Claim records were matched to motor policy periods using policy identifiers and loss dates. Reconciliation queries were also used to verify policy counts, exposure and claim totals.

Two different processes are used in this project:

| Process | Policy-period Records | Purpose |
| --- | --- | --- |
| **Portfolio Analysis** | 979,968 | Portfolio reporting and Power BI |
| **Modelling** | 931,449 | Frequency modelling and pure premium analysis |

*The modelling population excludes records with missing mileage or vehicle age, which are required for the selected frequency model.*

## 6. Frequency Modelling

**Objective**

Estimate the expected number of claims per policy-year and investigate the relationship between claims frequency and rating factors.

**Methodology**

A Negative Binomial GLM was selected after comparing alternative frequency models.

The modelling dataset contains:
- 931,449 policy-period observations.
- 748,128.70 policy-years of exposure.
- 106,838 matched claims.
  
The analysis compared:
- Poisson GLM with continuous rating variables.
- Poisson GLM with categorised rating variables.
- Negative Binomial GLM with continuous rating variables.

The Negative Binomial model was selected based on its ability to accommodate overdispersion and its model fit relative to the alternatives.

**Model diagnostics**

The selected model achieved an estimated Pearson dispersion statistic of approximately 0.99.

Model assessment included information criteria, dispersion analysis and residual diagnostics.

The selected model was used to generate annualised claim frequency estimates and predicted claim counts adjusted for policy exposure.

## 7. Severity Modelling

**Objective**

Estimate the expected claim cost, conditional on a claim having positive incurred cost.

**Methodology**

A Gamma GLM with a log link was selected for severity modelling because claim amounts are positive and strongly right-skewed.

The severity dataset contains:
- 110,901 positive-incurred claims.
- Five claim perils:
  - Bodily injury
  - Glass and hail
  - Own damage
  - Theft
  - Third-party property damage

A baseline model using claim peril as an explanatory variable was developed. Additional policyholder characteristics, including driver age, years licensed and no-claims bonus years, were subsequently investigated.

The additional variables did not demonstrate a convincing improvement in overall model performance, so the simpler peril-based model was retained for the pure premium calculation.

**Severity observations**

Claim severity varies substantially by peril. Bodily injury claims have considerably higher average incurred costs than property damage and glass claims.

The severity distribution is also highly skewed, with a small number of exceptionally large claims influencing aggregate results.

The analysis therefore considered both average and median severity, alongside model diagnostics and the influence of extreme observations

## 8. Pure Premium Calculation

**Objective**

Combine the frequency and severity estimates to calculate an indicative expected claims cost per policy-year.

The pure premium is calculated as:

Pure Premium = Expected Claim Frequency × Expected Claim Severity

The frequency model estimates the expected number of claims, while the severity model estimates average claim cost.

Since the frequency model includes claims with zero incurred cost but the Gamma severity model only includes positive-incurred claims, a portfolio-level positive-claim proportion is applied to adjust the predicted frequency.

The positive-incurred claim proportion used is approximately 98.75%.

The severity estimate is calculated using the historical distribution of positive-incurred claims across the five perils.

This approach produces a common weighted average severity, which is combined with the adjusted frequency estimates to calculate policy-level pure premiums.

**Aggregate results**

| Metric | Result |
| --- | --- |
| Modelling policy-periods | 931,449 |
| Total exposure | 748,128.70 |
| Predicted positive claims | 97,106.72 |
| Weighted average severity | €4,131.69 |
| Expected claims cost | €401.22 million |
| Aggregate pure premium | €536.29 |

The aggregate pure premium is calculated by dividing total expected claims cost by total exposure.

Estimated pure premium: €536.29 per policy-year.

## 9. Rating Factor Analysis

The project investigates claims experience across five rating factors:
1. Driver age
2. Years licensed
3. No-claims bonus years
4. Annual mileage
5. Vehicle age

Actual and predicted claims frequency and indicative pure premium are compared across the different categories.

Key observations include:
- Younger drivers and drivers with limited experience generally demonstrate higher observed claims frequency.
- Claims frequency generally decreases as no-claims bonus years increase.
- Higher annual mileage is associated with higher observed claims frequency.
- Vehicle age demonstrates a less straightforward relationship with claims frequency.
- Differences between actual and predicted frequency highlight areas where the selected model may under- or overestimate claims experience.

The pure premium comparisons use the same weighted average severity across rating categories. Consequently, differences in pure premium primarily reflect differences in modelled frequency rather than independently estimated severity differences.

## 10. Power BI Portfolio Dashboard

A Power BI dashboard was developed to provide an overview of the motor insurance portfolio.

The dashboard examines:
- Policy counts and exposure.
- Claims and incurred losses.
- Net written premium.
- Claims frequency.
- Average claim severity.
- Pure premium.
- Loss ratio.

Portfolio experience is analysed across the five rating factors used in the Python analysis.

The dashboard provides a visual summary of portfolio characteristics and claims experience, complementing the statistical modelling work.

## 11. Assumptions and Limitations

The following limitations should be considered when interpreting the results:
- Modelling population: The frequency and pure premium analysis uses a restricted population of 931,449 policy-period records, compared with 979,968 records in the portfolio overview.
- Missing data: Records with missing mileage or vehicle age are excluded from frequency modelling.
- Positive-claim adjustment: The positive-incurred claim proportion is based on the broader matched portfolio and is applied as a portfolio-level assumption to the modelling population.
- Common severity assumption: A single weighted average severity based on historical peril proportions is applied across policy-level frequency predictions. Risk-specific peril mixes are not separately modelled.
- In-sample analysis: Model fitting and assessment are conducted using the available modelling data. The results should not be interpreted as evidence of out-of-sample predictive performance.
- Claims development: Incurred claim amounts are based on the available incurred-to-date values and may change as outstanding claims develop.
- Indicative pricing: The calculated pure premium represents expected claims cost only. It does not include expenses, commission, reinsurance costs, profit margins, capital requirements or other commercial pricing adjustments.

## 12. Conclusion

This project demonstrates an end-to-end analytical approach to motor insurance pricing, combining relational data management, actuarial statistical modelling and business intelligence reporting.

The analysis uses a Negative Binomial GLM for claims frequency and a Gamma GLM for claims severity, with the resulting estimates combined to calculate an indicative pure premium.

Beyond the numerical results, the project highlights the importance of data quality, exposure measurement, model selection, diagnostic assessment and understanding the limitations of actuarial assumptions.

The workflow provides a practical foundation for further development in insurance pricing, risk analysis and actuarial modelling.



























