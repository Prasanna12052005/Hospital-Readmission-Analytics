# Hospital Readmission & Treatment Analytics

## Project Overview
This project analyzes hospital admissions, patient readmissions, hospital operations, and financial performance using 100,000 admission records.

## Project Objectives
- Analyze patient admission trends.
- Identify readmission patterns.
- Evaluate hospital operations.
- Analyze treatment charges.
- Provide business recommendations.

## Tools Used
- Excel - Data Cleaning
- Python - Exploratory Data Analysis
- MySQL - Business Analysis
- Power BI - Interactive Dashboards

## Key Performance Indicators

| Metric | Value |
|---|---:|
| Total Patients | 68,062 |
| Total Admissions | 100,000 |
| Average Length of Stay | 5.58 Days |
| Reported 30-Day Readmissions | 15,528 |
| Reported Readmission Rate | 15.53% |
| Total Charges | 7.78 Billion |
| Total Physicians | 200 |
| Total Wards | 10 |

## Power BI Dashboard Pages

### 1. Hospital Overview
![Hospital Overview](Screenshots/01_Hospital_Overview.png)

### 2. Patient & Readmission Analysis
![Readmission Analysis](Screenshots/02_Patient_Readmission_Analysis.png)

### 3. Hospital Operations Analysis
![Hospital Operations](Screenshots/03_Hospital_Operations.png)

### 4. Financial Analysis
![Financial Analysis](Screenshots/04_Financial_Analysis.png)

## Key Business Insights
- The reported 30-day readmission rate is 15.53%.
- Cerebral infarction has a reported readmission rate of 16.61%.
- Cardiology records the highest total charges.
- Chemotherapy has the highest average charges.
- The average hospital stay is 5.58 days.

## Business Recommendations
- Improve post-discharge patient follow-up.
- Monitor diagnoses with higher readmission rates.
- Review hospital resource utilization.
- Monitor treatment charges and financial performance.

## Data Validation and Limitations
- Major KPIs were cross-validated using SQL and Power BI.
- 7,640 reported readmissions could not be verified using subsequent admission records.
- Original readmission flags were retained.
- Average age differs by 0.01 between SQL and Power BI.
- The dataset covers January 2021 to April 2025.
- The decline in admissions should not be interpreted as a confirmed decline in hospital performance.
- The currency of treatment charges has not been confirmed.

## Conclusion
This project demonstrates end-to-end data analytics, including data cleaning, exploratory analysis, SQL validation, dashboard development, and business recommendations.

## Author
MK Prasanna
Aspiring Data Analyst