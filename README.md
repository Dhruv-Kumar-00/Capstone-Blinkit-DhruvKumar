# Capstone-Blinkit-DhruvKumar

# Delivery SLA Compliance Analysis

## Project Overview
This project analyses delivery operations to measure compliance with a 10-minute delivery Service Level Agreement (SLA). The objective is to understand delivery performance, identify areas for improvement, and provide actionable insights to operations stakeholders.

## Project Workflow

### 1. Data Cleaning – `clean.py` - A1
- Loaded the raw orders dataset (`orders_raw.csv`) and store reference dataset (`dark_stores.csv`).
- Removed duplicate records and test orders.
- Standardised city names using the official store reference data.
- Added store cluster information by merging datasets using `store_id`.
- Generated the cleaned dataset as `orders_clean.csv`.
- Created a reconciliation summary to track records before and after cleaning.

**Output:** `data/pandas_output/orders_clean.csv`

### 2. KPI Definition – SLA Compliance - A2
Defined the primary KPI to measure delivery performance.

- **KPI:** 10-Minute SLA Compliance
- **Definition:** Percentage of delivered orders completed within 10 minutes.
- **Formula:** (Compliant delivered orders / Total delivered orders with valid delivery time) × 100.
- **Starting Performance:** 84.26%
- **SLA Threshold:** 10 minutes or less.

### 3. SQL Analysis – `sql/` - A3
Loaded the cleaned dataset into SQLite and wrote SQL queries to calculate:
- Overall SLA compliance.
- SLA compliance by city.
- Weekly SLA compliance using SQLite's `STRFTIME('%W', ...)` function.

  **Outputs:** `data/sql_outputs/01_overall_compliance,02_city_compliance,03_weekly_compliance`

### 4. Pandas Analysis – `analysis.py` - A3
Used Python and Pandas to independently reproduce:
- Overall SLA compliance.
- City-wise SLA compliance.

Compared the Pandas results with the SQL outputs to verify that both methods produced matching figures.

### 5. Stakeholder Analysis – `docs/` - A4
Identified five key stakeholders:
- Regional Operations Director
- City Operations Heads
- Dark-Store Managers
- Finance Team
- Data Team

Mapped stakeholders using an interest-versus-influence matrix and defined suitable communication actions. Also documented the director's Ask / Need / Build requirements.

### 6. Day-Part Analysis – `sql/daypart_analysis.sql` - B1
Analysed SLA compliance across five day-parts: Morning, Midday, Afternoon, Evening, and Night.

- Identified Evening as the weakest period, with **70.26% compliance**.
- Observed that the other four day-parts maintained compliance above 92%.
- Highlighted evening operations as a major area requiring improvement.

**Output:** `data/sql_outputs/daypart_analysis.csv`

### 7. Cluster Analysis – `sql/cluster_analysis.sql`- B2
Compared delivery performance across eight store clusters using order volume, late orders, and SLA compliance.

- Used SQL window functions (`DENSE_RANK()`) to rank clusters within each city.
- Identified **Whitefield (Bengaluru)** as the weakest-performing cluster, with **74.46% compliance**.
- Compared Mumbai clusters and observed relatively small differences in their performance.

**Output:** `data/sql_outputs/cluster_analysis.csv`

### 8. Category Analysis – `analysis.py` - B3
Used Pandas to evaluate delivery compliance across product categories and identify category-specific performance gaps.

- Identified **Fruits & Vegetables (80.07%)** and **Ice Cream & Frozen (83.07%)** as the two weakest categories overall.
- Compared their performance across Bengaluru and Mumbai.
- Analysed category performance during Evening hours versus other day-parts.
- Found that both categories experienced a substantial decline in Evening compliance.

### 9. Bottleneck Identification – `analysis.py` - B4
Calculated excess late orders to identify the segments contributing disproportionately to delivery delays.

The analysis highlighted three major bottlenecks:

- **Evening:** 1,034 excess late orders.
- **Bengaluru – Whitefield:** 243 excess late orders.
- **Mumbai – Fruits & Vegetables:** 195 excess late orders.

These findings helped prioritise operational areas for further investigation.

### 10. Statistical Evidence Check – `analysis.py` - B5
Used mean delivery-time differences, standard errors, and 95% confidence intervals to validate the identified bottlenecks.

- Confirmed statistically meaningful differences in average delivery times for Evening, Whitefield, and Mumbai Fruits & Vegetables.
- Compared Ice Cream & Frozen with Grocery & Staples.
- Found that the difference between these categories was small overall and not statistically clear outside Evening hours.

**Outcome:** The evidence supports prioritising evening operations, Whitefield, and Mumbai Fruits & Vegetables for operational improvement.

### 11. Tableau Dashboard Specification – `dashboard_spec.md` - C1

Prepared a text-based Tableau dashboard specification for regional operations heads, using the results generated from SQL and Pandas analysis.

Defined five worksheets:

- **Overall SLA Compliance:** Displays the overall compliance of 84.26% against the 90% target.
- **Weekly Compliance:** Shows the weekly trend, declining from 86.51% in Week 1 to 81.26% in Week 4.
- **Day-Part Compliance:** Highlights Evening as the weakest period with 70.26% compliance.
- **Cluster Compliance:** Compares delivery performance across eight store clusters and highlights underperforming clusters.
- **Category Compliance:** Compares SLA compliance across six product categories.

Each worksheet includes its business question, chart type, Tableau shelf configuration, colour coding, filters, and the values displayed.

### 12. Dashboard Interactivity – C2

Specified interactive features to help regional operations heads explore delivery performance.

- **City Filter:** Applied across all five worksheets to allow users to view Bengaluru and Mumbai performance separately.
- **Top-N Parameter:** Created a parameter specification with an integer value of 5, a minimum of 3, and a maximum of 8.
- The parameter limits the cluster chart to the top N clusters based on excess late orders.
- Added three dashboard annotation specifications:
  - **Mark Annotation:** Highlights overall SLA compliance of 84.26% against the 90% target.
  - **Point Annotation:** Highlights Evening compliance of 70.26%.
  - **Area Annotation:** Highlights the decline in weekly compliance from 86.51% to 81.26%.

### 13. Dashboard Layout and Refresh – C3

Specified the dashboard layout on a 1200 × 768 pixel canvas.

- Arranged the dashboard title, filters, KPI summary, weekly trend, day-part analysis, cluster analysis, and category analysis in a logical viewing sequence.
- Positioned the overall KPI prominently to provide an immediate understanding of delivery performance.
- Added a key operational takeaway section to summarise the major findings.

**Refresh Strategy:**
- Recommended a scheduled daily refresh (once every 24 hours).
- Daily updates provide sufficiently fresh information for regional operational reviews.
- Real-time refresh was not recommended because continuous processing, frequent database queries, and additional infrastructure would increase operational costs without sufficient benefit for periodic reviews.

**Output:** `dashboard_spec.md`

### 14. Key Project Findings

The analysis identified the following priority areas:

- Overall delivery compliance is **84.26%**, below the 90% target.
- Evening operations have the lowest compliance at **70.26%**.
- Whitefield in Bengaluru is the weakest-performing cluster at **74.46%**.
- Fruits & Vegetables in Mumbai has particularly low compliance at **74.34%**.
- Statistical evidence supports prioritising these three operational bottlenecks for further investigation.

The project combines data cleaning, SQL, Python, statistical analysis, stakeholder understanding, and dashboard planning to turn delivery data into actionable operational insights.

### 15. AI-Assisted Data Audit – D1

Created a reusable AI prompt to perform an initial audit of the raw orders dataset (`orders_raw.csv`).

- Designed a structured prompt with four parts: Task, Context, Constraints, and Output Format.
- Instructed the AI to inspect the dataset structure, column profiles, date range, and data-quality issues.
- Required calculations to be supported by code rather than assumptions.
- Included instructions to identify missing information and ask questions where the data was insufficient.

**Output:** `ai/prompt_library.md`

### 16. D2 – Audit a Draft

Reviewed an AI-generated draft containing eight incorrect or unsupported claims about the delivery dataset.

- Verified the raw order count, date range, city-wise figures, and delivery-time statistics.
- Identified errors related to test records and inconsistent city names.
- Highlighted an invented customer satisfaction metric because the dataset does not contain a satisfaction column.
- Corrected the weekly compliance calculation and identified unsupported claims about rider shortages and cluster closures.
- Provided SQL queries and Pandas code to verify the corrections.

**Output:** `ai/draft_audit.md`

**Outcome:** Demonstrated the importance of validating AI-generated insights against the actual dataset and supporting calculations.

### 17. Reusable Python Pipeline – D3

Created `pipeline.py` to combine data cleaning, reconciliation, and SLA analysis into a single reproducible workflow.

The pipeline contains three main functions:

- **`clean(raw, stores)`:** Removes duplicate and test records, standardises city information using the store reference dataset, and adds cluster details.
- **`check(raw, clean)`:** Prints a reconciliation summary showing raw rows, duplicates removed, test orders removed, clean rows, cancelled orders, and delivered orders.
- **`summarize(clean)`:** Prints overall SLA compliance, city-wise compliance, and identifies the worst-performing cluster.

The raw dataset filename is defined in one place within the script, making it easier to update the input file when required.

Running `python pipeline.py` reproduces the data-cleaning reconciliation and the main overall and city-wise SLA analysis results. It also generates the cleaned dataset.

**Output:** `pipeline.py` and `data/pandas_output/orders_clean.csv`

**Outcome:** Improved reproducibility by combining the main cleaning and analysis steps into one Python script.
**Repository Structure**
```
Capstone-Blinkit-DhruvKumar/
├── ai/
|   ├── draft_audit.md
|   └── prompt_library.md
├── data/
│   ├── pandas_output/
│   │   └── orders_clean.csv
│   └── sql_outputs/
│       ├── 01_overall_compliance.csv
│       ├── 02_city_compliance.csv
│       ├── 03_weekly_compliance.csv
│       ├── daypart_analysis.csv
│       └── cluster_analysis.csv
├── docs/
|   ├── E1_manager_explainer.md
|   ├── E2_decision_memo.md
|   ├── E3_index_analysis.md
│   └── stakeholder_analysis.md
├── sql/
│   ├── overall_compliance.sql
│   ├── city_compliance.sql
│   ├── weekly_compliance.sql
│   ├── daypart_analysis.sql
│   └── cluster_analysis.sql
├── AI_LOG.md
├── README.md
├── analysis.py
├── clean.py
├── dark_store.csv
├── dashboard_spec.md
├── make_data.py
├── orders_raw.csv
└── pipeline.py

```
## Tools & Technologies
- Python (Google Colab)
- Pandas (Google Colab)
- SQLite
- Sublime text editor
- Chat GPT 
- Docs (Google Docs)


