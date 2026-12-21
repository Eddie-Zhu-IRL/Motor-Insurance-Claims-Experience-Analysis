# Motor-Insurance-Claims-Experience-Analysis
Motor insurance claims experience analysis using Python, PostgreSQL, and Power BI, focusing on data preparation, claims aggregation, exposure analysis and rating-factor assessment.
## 1. Project Overview
This project develops an end-to-end motor insurance pricing analysis using PostgreSQL, Python and Power BI.

The dataset was sourced from Kaggle, under the IAA AI Assisted Hackathon 2026 challenge:

*Create a pricing model for a novel market as well as a pricing tool that can be used by an Actuarial team.*

Inspired by this challenge, the project focuses on analysing motor insurance claims experience, identifying relationships between policyholder and vehicle characteristics and claims risk, and estimating an indicative pure premium using frequency and severity modelling.

The project demonstrates an actuarial workflow covering data preparation, exploratory analysis, Generalised Linear Models (GLMs), pure premium calculation and portfolio-level reporting.

## 2. Dataset Source and Acknowledgement
Source: Kaggle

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
├── Power BI/
│   ├── Motor_Portfolio_Overview.pbix
│   └── screenshots/
│
├── Python/
│   ├── 01_motor_frequency_glm.ipynb
│   ├── 02_motor_severity_glm.ipynb
│   └── 03_motor_pure_premium.ipynb
│
└── SQL/
    ├── SQL scripts for data preparation
    ├── SQL views for analysis
    └── Reconciliation queries
```

## 5. Data Preparation and SQL

PostgreSQL was used to organise the source data into three schemas:
- raw: Imported source datasets.
- core: Structured and prepared insurance data.
- analysis: Analytical views and modelling datasets.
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
Methodology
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
Model diagnostics
The selected model achieved an estimated Pearson dispersion statistic of approximately 0.99.

Model assessment included information criteria, dispersion analysis and residual diagnostics.

The selected model was used to generate annualised claim frequency estimates and predicted claim counts adjusted for policy exposure.







