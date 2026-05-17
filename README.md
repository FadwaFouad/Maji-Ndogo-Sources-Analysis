* # Maji Ndogo Water Sources Analysis

## 📌 Project Overview
Maji Ndogo is facing a critical water crisis, impacting thousands of residents across various provinces and towns. This project analyzes a database of **60,000 records** to uncover the root causes of water insecurity, identify which areas are suffering the most, and evaluate the specific issues plaguing different water sources (e.g., rivers, wells, shared taps). 

The ultimate goal of this analysis is to provide local government officials and field engineers with data-driven, actionable insights to optimize resource allocation, reduce queue waiting times, and systematically deploy infrastructure repairs where they are needed most.

---

## 🎯 Business Problems & Key Questions
To effectively address the crisis, this analysis focuses on answering two major structural questions:
1. **Geographic Distribution:** Are there specific provinces or towns where certain water sources are more abundant or heavily relied upon?
2. **Targeted Interventions:** What are the specific failure points for each water source type, and how can we prioritize solutions for the most vulnerable provinces and towns?

---
## Dashboards 

<img width="703" height="385" alt="% sources per provices" src="https://github.com/user-attachments/assets/0ad53832-50fb-4b88-90e0-2aa212195209" />

---

<img width="605" height="340" alt="Hawassa&#39;s towns water sources" src="https://github.com/user-attachments/assets/c07262dd-d56e-4061-853c-6fa573b20314" />

---

## 🛠️ Tech Stack & Tools
* **Database Management & Querying:** MySQL Workbench (Complex joins, views, window functions, and temporary tables)
* **Data Exploration & Documenting:** Jupyter Notebook
* **Data Visualization & Analytics:** Microsoft Excel (Pivot Tables & Charts)

---

## 📈 Methodology & Technical Implementation

### 1. Data Consolidating & View Creation
To prepare the raw data for analysis, a master view was created (`sources_analysis_view.sql`) by writing complex SQL `JOIN` statements. This linked separate infrastructure, geographical, and survey tables into a single, analysis-ready structure.

### 2. Regional Source Aggregation
Using conditional logic (`CASE WHEN... THEN... ELSE`), data was aggregated in `percentage_sources_per_province.sql` and `town_aggregated_water_access.sql`. This allowed for calculating the exact percentage distribution of water source types (river, well, shared tap, etc.) for every individual town and province.

### 3. Action Plan & Live Progress Tracking
A dedicated tracking table (`Project_progress_table.sql`) was developed using `INSERT INTO` statements. This table outlines the specific improvement required for a town, links it to a specialized solution based on the source type, and gives field engineers a live database object to update as infrastructure repairs progress.

---

## 📊 Key Insights & Dashboard Findings
Analysis of the Excel dashboards revealed critical metrics regarding Maji Ndogo’s current water infrastructure:

* **Rural Vulnerability:** The vast majority of water sources in Maji Ndogo are located in rural areas, which traditionally face longer maintenance delays.
* **Overcrowded Shared Taps:** **43% of the population** relies heavily on shared public taps. Shockingly, in the worst-affected areas, up to **2,000 people** are forced to share a single tap, causing massive queue lines and long waiting times.
* **Low Household Infrastructure:** Only **31% of the entire population** has direct water infrastructure installed inside their homes.
* **Contaminated Well Water:** Wells serve **18% of the population**; however, a deep-dive analysis revealed that **only 28% of these wells are clean** and safe for consumption, leaving 72% polluted or broken.

---

## 🛠️ How to Run the Code & Replicate Analysis

1. **Database Setup:** Open MySQL Workbench and import/run `data/md_water_services.sql` to generate the core schema and populate the 60,000 records.
2. **Build the Master View:** Run `sql/views/sources_analysis_view.sql` to compile the baseline tables into a consolidated analytic layer.
3. **Execute Analysis Queries:** Run the scripts inside `sql/query/` to see the percentage distributions and regional breakdowns.
4. **Deploy Tracking:** Run `sql/tables/Project_progress_table.sql` to establish the engineering workflow table.

---

## 🧠 Key Takeaways & Skills Learned
Through this project, I advanced my technical data analytics toolkit by mastering:

* **Database Optimization:** Creating persistent Database Views and optimized `TEMPORARY TABLE` structures to manage complex datasets efficiently.
* **Conditional Logic:** Implementing advanced conditional logic with `CASE WHEN` statements to bucket data into meaningful categories.
* **Advanced Aggregations:** Utilizing multi-table `JOIN` statements and nested `GROUP BY` aggregations to derive granular, geographic KPIs.
* **Data Engineering Workflows:** Transitioning data insights into direct business action by building structured tracking systems via `INSERT INTO` workflows.

## 📂 Project Structure
```text
├── data/
│   ├── md_water_services.sql            # Core database dump file
│   └── Data_dictionary.pdf              # Schema and data definitions
├── sql/
│   ├── tables/
│   │   └── Project_progress_table.sql   # Track engineering fixes and project deployment
│   ├── views/
│   │   └── sources_analysis_view.sql    # Consolidated master view joining multiple tables
│   └── query/
│       ├── percentage_sources_per_province.sql  # Case-statement analysis of sources by region
│       └── town_aggregated_water_access.sql     # Metrics aggregated at the town level
└── dashboard/
    ├── Hawassa's towns water sources.png # Visualization focused on the Hawassa region
    ├── percentage sources per provinces.png # Regional water source breakdown
    └── Towns Water Sources.png          # High-level overview of town water access


