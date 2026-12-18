# Capstone-Blinkit-DhruvKumar

# Delivery SLA Compliance Analysis

## Project Overview
This project analyses delivery operations to measure compliance with a 10-minute delivery Service Level Agreement (SLA). The objective is to understand delivery performance, identify areas for improvement, and provide actionable insights to operations stakeholders.

## Project Workflow

### 1. Data Cleaning – `clean.py`
- Loaded the raw orders dataset (`orders_raw.csv`) and store reference dataset (`dark_stores.csv`).
- Removed duplicate records and test orders.
- Standardised city names using the official store reference data.
- Added store cluster information by merging datasets using `store_id`.
- Generated the cleaned dataset as `orders_clean.csv`.
- Created a reconciliation summary to track records before and after cleaning.

**Output:** `data/pandas_output/orders_clean.csv`

### 2. KPI Definition – SLA Compliance
Defined the primary KPI to measure delivery performance.

- **KPI:** 10-Minute SLA Compliance
- **Definition:** Percentage of delivered orders completed within 10 minutes.
- **Formula:** (Compliant delivered orders / Total delivered orders with valid delivery time) × 100.
- **Starting Performance:** 84.26%
- **SLA Threshold:** 10 minutes or less.

### 3. SQL Analysis – `sql/`
Loaded the cleaned dataset into SQLite and wrote SQL queries to calculate:
- Overall SLA compliance.
- SLA compliance by city.
- Weekly SLA compliance using SQLite's `STRFTIME('%W', ...)` function.

  **Outputs:** `data/sql_outputs/01_overall_compliance,02_city_compliance,03_weekly_compliance`

### 4. Pandas Analysis – `analysis.py`
Used Python and Pandas to independently reproduce:
- Overall SLA compliance.
- City-wise SLA compliance.

Compared the Pandas results with the SQL outputs to verify that both methods produced matching figures.

### 5. Stakeholder Analysis – `docs/`
Identified five key stakeholders:
- Regional Operations Director
- City Operations Heads
- Dark-Store Managers
- Finance Team
- Data Team

Mapped stakeholders using an interest-versus-influence matrix and defined suitable communication actions. Also documented the director's Ask / Need / Build requirements.

### 6. Day-Part Analysis – `sql/daypart_analysis.sql`
Analysed SLA compliance across five day-parts: Morning, Midday, Afternoon, Evening, and Night.

- Identified Evening as the weakest period, with **70.26% compliance**.
- Observed that the other four day-parts maintained compliance above 92%.
- Highlighted evening operations as a major area requiring improvement.

**Output:** `data/sql_outputs/daypart_analysis.csv`

### 7. Cluster Analysis – `sql/cluster_analysis.sql`
Compared delivery performance across eight store clusters using order volume, late orders, and SLA compliance.

- Used SQL window functions (`DENSE_RANK()`) to rank clusters within each city.
- Identified **Whitefield (Bengaluru)** as the weakest-performing cluster, with **74.46% compliance**.
- Compared Mumbai clusters and observed relatively small differences in their performance.

**Output:** `data/sql_outputs/cluster_analysis.csv`

### 8. Category Analysis – `analysis.py`
Used Pandas to evaluate delivery compliance across product categories and identify category-specific performance gaps.

- Identified **Fruits & Vegetables (80.07%)** and **Ice Cream & Frozen (83.07%)** as the two weakest categories overall.
- Compared their performance across Bengaluru and Mumbai.
- Analysed category performance during Evening hours versus other day-parts.
- Found that both categories experienced a substantial decline in Evening compliance.

### 9. Bottleneck Identification – `analysis.py`
Calculated excess late orders to identify the segments contributing disproportionately to delivery delays.

The analysis highlighted three major bottlenecks:

- **Evening:** 1,034 excess late orders.
- **Bengaluru – Whitefield:** 243 excess late orders.
- **Mumbai – Fruits & Vegetables:** 195 excess late orders.

These findings helped prioritise operational areas for further investigation.

### 10. Statistical Evidence Check – `analysis.py`
Used mean delivery-time differences, standard errors, and 95% confidence intervals to validate the identified bottlenecks.

- Confirmed statistically meaningful differences in average delivery times for Evening, Whitefield, and Mumbai Fruits & Vegetables.
- Compared Ice Cream & Frozen with Grocery & Staples.
- Found that the difference between these categories was small overall and not statistically clear outside Evening hours.

**Outcome:** The evidence supports prioritising evening operations, Whitefield, and Mumbai Fruits & Vegetables for operational improvement.

## Repository Structure

```text
├── data/
├── pandas_output
│   └── orders_clean.csv
├── sql_outputs
|   ├── 01_overall_compliance.csv
|   ├── 02_city_compliance.csv
|   ├── 03_weekly_compliance.csv
|   ├── daypart_analysis.csv
|   └── cluster_analysis.csv
├── sql/
│   ├── overall_compliance.sql
│   ├── city_compliance.sql
│   ├── weekly_compliance.sql
|   ├── daypart_analysis.sql
|   └── cluster_analysis.sql  
├── docs/
│   └── stakeholder_analysis.md
├── clean.py
├── analysis.py
└── README.md
```

## Tools & Technologies
- Python
- Pandas
- SQLite
- Sublime text editor
  


