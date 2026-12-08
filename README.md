# Student Academic Performance & Retention Analytics
**End-to-End Data Analyst Portfolio Project | MS SQL Server (T-SQL) • MS Excel • Power BI**

![Executive Power BI Dashboard](screenshots/01_Executive_PowerBI_Dashboard.png)

## 1. Business Problem & Objective
Higher-education institutions often rely on aggregate pass rates that mask program-level disparities and early dropout signals. This project analyzes **200 student records across 7 academic programs, 30 global cities, and 5 enrollment cohorts (2021–2025)** to:
1. Benchmark academic performance and pass rates across programs and academic years.
2. Quantify the relationship between **attendance** and **exam marks**.
3. Segment students into actionable risk tiers (`Critical Risk`, `Watchlist`, `On Track`, `Honors`) for targeted faculty intervention.

---

## 2. Tech Stack & Architecture
| Layer | Tool | Deliverable |
| :--- | :--- | :--- |
| **Database & ETL** | MS SQL Server (T-SQL) | `sql/01_schema_and_data_audit.sql`, `sql/02_exploratory_and_kpi_queries.sql` |
| **Spreadsheet Modeling** | MS Excel (Formulas, Charts) | `excel/Student_Performance_Analytics_Workbook.xlsx` |
| **BI & Semantic Layer** | Power BI (DAX + Star Schema) | `powerbi/DAX_Measures_and_Data_Model.dax` |
| **Visual Documentation** | High-Res PNG Dashboards | `screenshots/*.png` |

---

## 3. Key Analytical Findings
* **Overall Performance:** Average marks stand at **65.74 / 100** (Median: 67.0) with an **89.0% pass rate** and **76.17% average attendance**.
* **Program Gap:** **B.Tech Computer Science** leads (`70.03` avg marks, `94.59%` pass rate), followed by **BSc Data Science** (`69.06`). **BA Economics** (`59.86`) and **BBA** (`61.41`, `79.31%` pass rate) trail significantly.
* **Attendance ≠ Automatic Mastery (`r = 0.005`):** Correlation between attendance and marks is near zero. High attendance does not guarantee high marks—pointing to curriculum difficulty and assessment design as primary levers rather than seat-time alone.
* **The "Sophomore Slump":** Average marks drop from **68.54** in Year 1 to **63.25** in Year 2 and **63.74** in Year 3 before recovering to **67.05** in Year 4.
* **Immediate Intervention Target:** **17 students (8.5%)** fall into the **Critical Risk** tier (Marks < 50 and Attendance < 65%), with BA Economics, BBA, and MCA carrying the highest risk concentrations.

---

## 4. Visual Showcase

### Program & Academic Year Deep Dive
![Course and Cohort Deep Dive](screenshots/02_Course_and_Cohort_DeepDive.png)

### Risk Segmentation & Intervention Priority
![At-Risk Intervention Matrix](screenshots/03_At_Risk_Intervention_Matrix.png)

### MS SQL Server (T-SQL) Query & Output
![SQL Query Output Preview](screenshots/04_SQL_Query_Output_Preview.png)

---

## 5. Repository Structure
```text
student-performance-analytics-portfolio/
├── README.md
├── data/
│   └── students_200_rows.csv
├── sql/
│   ├── 01_schema_and_data_audit.sql
│   └── 02_exploratory_and_kpi_queries.sql
├── excel/
│   └── Student_Performance_Analytics_Workbook.xlsx
├── powerbi/
│   └── DAX_Measures_and_Data_Model.dax
└── screenshots/
    ├── 01_Executive_PowerBI_Dashboard.png
    ├── 02_Course_and_Cohort_DeepDive.png
    ├── 03_At_Risk_Intervention_Matrix.png
    └── 04_SQL_Query_Output_Preview.png
```
