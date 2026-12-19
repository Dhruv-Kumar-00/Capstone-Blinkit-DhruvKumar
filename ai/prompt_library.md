# **AI Prompt Library**

## **Delivery SLA Compliance Analysis**

This folder contains prompts used during the project to support AI-assisted data exploration, analysis, and interpretation.

### **D1. First-Read Prompt**

**Task:** Perform an initial data audit of `orders_raw.csv` to understand its structure, delivery performance, and data quality before analysis.

**Context:** Use the columns `order_id` (text), `store_id` (text), `city` (text), `order_ts` (datetime), `delivery_minutes` (numeric), `status` (text), and `category` (text). Identify the actual status values present. Treat a delivered order as on-time when `delivery_minutes` is less than or equal to 10 minutes.

**Constraints:** Use only the listed columns. Compute all statistics using code, not estimates. List assumptions explicitly instead of guessing. If a requested number cannot be computed from the available data, clearly state why.

**Format:** Report:

1. Total rows, columns, and date range.  
2. Column profile with data types, missing values, and distinct values.  
3. Data quality issues, including duplicates, invalid values, and inconsistencies.  
4. Three headline numbers: total orders, delivered-order count, and on-time SLA compliance, with the code used to calculate each.  
5. Questions requiring clarification from the data owner.

