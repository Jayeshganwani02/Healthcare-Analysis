# # Healthcare Analytics Dashboard | SQL Server + Power BI

An end-to-end data analytics project that cleans raw hospital data in **SQL Server**, models it as a **star schema**, and presents insights in a two-page **Power BI** dashboard.

## Dashboard Preview

**Page 1: Executive Overview**
![Executive Overview](images/executive-overview.png)

**Page 2: Financial & Operational**
![Financial and Operational](images/financial-operational.png)

## Business Objective

Give hospital leadership a single view of patient volume, revenue, cost drivers and length of stay, so they can answer:

- How much revenue do we generate, and from which medical conditions and insurers?
- How are patient admissions trending over time?
- Which admission types and patient groups drive cost and longer stays?
- How are test results distributed across conditions?

Full requirements are in the [Business Requirements Document](docs/Healthcare_Report_BRD.docx).

## Key Metrics (KPIs)

| KPI | Value |
|---|---|
| Total Patients | 56K |
| Total Revenue | $1,417.5M |
| High Cost Emergency Cases | 7K |
| Average Bill | $25.5K |
| Average Length of Stay | 16 days |

## Tools Used

- **SQL Server (T-SQL)**: data cleaning, views, dimensional modeling
- **Power BI Desktop**: data model, DAX measures, interactive visuals
- **Microsoft Word**: Business Requirements Document

## Project Workflow

1. **Cleaning layer**: `Healthcare_Cleaned` view trims names, builds age groups, calculates Length of Stay, caps negative billing at 0 and removes rows where discharge is before admission.
2. **Data modeling layer**: star schema with `Dim_Patient`, `Dim_Hospital` and `Fact_Medical_Encounters`.
3. **Reporting query**: adds a `Cost_Category` (Low / Medium / High) for Power BI.
4. **Visualization**: Power BI report with slicers for Year, Admission Type, Gender and Hospital.

## Dashboard Pages

**Executive Overview**: Billing by Medical Condition, Patient Admissions Trend, Gender Split, Age Groups.

**Financial & Operational**: Revenue by Insurance Provider, Length of Stay by Admission Type, Test Results by Medical Condition.

## Key Insights

- Billing is spread almost evenly across the six conditions (about $0.24bn each).
- UnitedHealthcare is the top insurer by revenue (about $294M); the five insurers sit within about 5% of each other.
- Emergency and Elective admissions average 16 days; Urgent averages 15.
- The 56+ age group has the most patients (about 24.5K).
- Test results split almost equally into Normal, Abnormal and Inconclusive for every condition.

## Repository Structure

```
healthcare-analytics-powerbi-dashboard/
├── README.md
├── data/
│   └── healthcare_dataset.csv
├── sql/
│   └── healthcare_data_modeling.sql
├── powerbi/
│   └── Healthcare_Analysis.pbix
├── docs/
│   └── Healthcare_Report_BRD.docx
└── images/
    ├── executive-overview.png
    └── financial-operational.png
```

## How to Run

1. Load `data/healthcare_dataset.csv` into SQL Server as a table named `healthcare_dataset`.
2. Run `sql/healthcare_data_modeling.sql` to create the cleaned view, dimension tables and fact table.
3. Open `powerbi/Healthcare_Analysis.pbix` in Power BI Desktop.
4. Update the data source (Home > Transform data > Data source settings) to point to your SQL Server instance, then click **Refresh**.

## Data Source

The dataset is a publicly available, synthetic healthcare dataset. It contains no real patient information.

## Author

**Your Name**
Jayesh Ganwani
