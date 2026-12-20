# Healthcare Data Analytics | SQL Server & Power BI

## Project Overview
This project analyzes healthcare data to uncover insights
into hospital operations, patient admissions, medical
billing, insurance providers, and patient demographics.
The goal is to transform healthcare data into meaningful
business insights through SQL Server and interactive
Power BI dashboards.

## Tools & Technologies
- SQL Server: Data cleaning and transformation
- SQL: Data analysis and data modeling
- Power BI: Dashboard development and visualization
- DAX: KPI and measure calculations

## Business Problem
Healthcare organizations need better visibility into:
- Patient admission trends
- Hospital revenue performance
- Medical condition billing
- Insurance provider revenue
- Patient demographics
- Hospital length of stay
- High-cost emergency cases
This project provides an analytical dashboard to help
stakeholders monitor these metrics.

## Dataset
The project analyzes approximately 56,000 healthcare
records, covering information such as:
- Patient demographics
- Medical conditions
- Admission and discharge dates
- Hospital information
- Billing amounts
- Insurance providers
- Admission types
- Test results

## Data Cleaning & Transformation
SQL Server was used to prepare the data.
Key transformations included:
1. Cleaning patient names using TRIM()
2. Creating age groups using CASE statements
3. Calculating Length of Stay using DATEDIFF()
4. Handling negative billing amounts
5. Filtering invalid admission and discharge dates
6. Creating patient and hospital dimension tables
7. Creating a medical encounters fact table

## Dashboard 1: Executive Overview
![Executive Overview](screenshots/Healthcare_Executive_Overview.png)

### Key Performance Indicators
| KPI | Value |
|-----|-------|
| Total Patients/Encounters | 56K |
| Total Revenue | $1,417.5M |
| High-Cost Emergency Cases | 7K |
| Average Billing | $25.5K |
| Average Length of Stay | 16 Days |

### Dashboard Features
- Billing by Medical Condition
- Patient Admissions Trend
- Gender Distribution
- Patient Age Group Analysis
- Interactive Hospital Filters
- Year and Admission Type Slicers

## Dashboard 2: Financial & Operational Analysis
![Financial Dashboard](screenshots/Healthcare_Financial_Operational.png)

### Dashboard Features
- Revenue by Insurance Provider
- Length of Stay by Admission Type
- Test Results by Medical Condition
- Interactive Year, Gender, and Hospital Filters

## Key Insights
### 1. Healthcare Revenue
Total reported billing revenue is approximately
$1.42 billion.
### 2. Insurance Provider Analysis
UnitedHealthcare contributes approximately $294M,
the highest billing revenue among the displayed
insurance providers.
### 3. Hospital Operations
The average patient length of stay is approximately
16 days.
### 4. Patient Demographics
The 56+ age group has the highest patient volume.
### 5. Medical Condition Billing
Billing is distributed relatively evenly across
the six displayed medical conditions.

## Business Recommendations
- Monitor high-cost emergency admissions.
- Analyze factors contributing to longer hospital stays.
- Track insurance provider revenue performance.
- Support capacity planning using admissions trends.
- Use demographic insights for resource allocation.

## Project Workflow
1. Understand healthcare business requirements
2. Collect and inspect healthcare data
3. Clean and transform data using SQL Server
4. Prepare the analytical data model
5. Connect data to Power BI
6. Create KPIs and visualizations
7. Develop interactive dashboards
8. Extract and communicate business insights

## Repository Structure
- data/: Dataset, if approved for public sharing
- sql/: SQL cleaning and transformation queries
- powerbi/: Power BI report file
- screenshots/: Dashboard screenshots
- documentation/: Business requirements document

## Conclusion
This project demonstrates practical skills in SQL,
Power BI, data cleaning, data modeling, dashboard
development, and business analytics.
It helps transform healthcare records into actionable
information for financial and operational monitoring.

## Author
Jayesh Ganwani
