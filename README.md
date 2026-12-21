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
text///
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
///
    ├── SQL scripts for data preparation
    ├── SQL views for analysis
    └── Reconciliation queries

