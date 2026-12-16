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

  **Outputs:** `/01_overall_compliance,02_city_compliance,03_weekly_compliance`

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

## Repository Structure

```text
├── data/
│   └── orders_clean.csv
├── sql/
│   ├── overall_compliance.sql
│   ├── city_compliance.sql
│   └── weekly_compliance.sql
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
  

## Project Outcome
The project establishes a repeatable process for cleaning delivery data, measuring SLA performance, validating results using two analytical methods, and communicating findings to key operational stakeholders.
