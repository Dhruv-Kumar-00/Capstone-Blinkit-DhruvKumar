# Tableau Dashboard Specification

## Delivery SLA Compliance Analysis

**Dashboard Audience:** Regional Operations Heads  
**KPI:** 10-Minute SLA Compliance  
**Target:** 90%  
**SLA Definition:** Percentage of delivered orders completed within 10 minutes.

## C1. Five Worksheets

### Worksheet 1: Overall SLA Compliance

* **Question Answered:** Are we meeting the 90% delivery target?  
* **Chart Type:** KPI / Big Number  
* **Columns Shelf:** SLA Compliance %  
* **Rows Shelf:** None  
* **Marks (Colour):** Red below 90%; Green at or above 90%.  
* **Filters:** City, Date  
* **Values Shown:** Overall compliance: **84.26%**; Target: **90%**; Gap: **\-5.74 percentage points**.

### Worksheet 2: Weekly Compliance

* **Question Answered:** How is SLA compliance changing week by week?  
* **Chart Type:** Line Chart  
* **Columns Shelf:** Week  
* **Rows Shelf:** SLA Compliance %  
* **Marks (Colour):** Red below 90%; Green at or above 90%.  
* **Filters:** City, Week  
* **Values Shown:**  
  * Week 1: **86.51%**  
  * Week 2: **85.52%**  
  * Week 3: **83.73%**  
  * Week 4: **81.26%**

### Worksheet 3: Day-Part Compliance

* **Question Answered:** During which time of day are deliveries most delayed?  
* **Chart Type:** Bar Chart  
* **Columns Shelf:** Day-Part  
* **Rows Shelf:** SLA Compliance %  
* **Marks (Colour):** Red below 90%; Green at or above 90%.  
* **Filters:** City, Day-Part  
* **Values Shown:**  
  * Morning: **92.19%**  
  * Midday: **92.62%**  
  * Afternoon: **92.83%**  
  * Evening: **70.26%**  
  * Night: **92.89%**

### Worksheet 4: Cluster Compliance

* **Question Answered:** Which store clusters are failing to meet the SLA target?  
* **Chart Type:** Horizontal Bar Chart  
* **Columns Shelf:** SLA Compliance %  
* **Rows Shelf:** Cluster  
* **Marks (Colour):** Green at or above 90%; Red below 90%.  
* **Filters:** City, Cluster  
* **Values Shown:**  
  * Bengaluru – Whitefield: **74.46%**  
  * Bengaluru – Koramangala: **88.31%**  
  * Bengaluru – Indiranagar: **88.50%**  
  * Bengaluru – HSR Layout: **88.53%**  
  * Mumbai – Lower Parel: **83.43%**  
  * Mumbai – Andheri West: **83.62%**  
  * Mumbai – Powai: **83.66%**  
  * Mumbai – Bandra: **83.72%**

### Worksheet 5: Category Compliance

* **Question Answered:** Which product categories have the lowest delivery compliance?  
* **Chart Type:** Horizontal Bar Chart  
* **Columns Shelf:** SLA Compliance %  
* **Rows Shelf:** Category  
* **Marks (Colour):** Red below 90%; Green at or above 90%.  
* **Filters:** City, Category  
* **Values Shown:**  
  * Fruits & Vegetables: **80.07%**  
  * Ice Cream & Frozen: **83.07%**  
  * Personal Care & Household: **84.82%**  
  * Grocery & Staples: **85.56%**  
  * Dairy & Bakery: **85.95%**  
  * Snacks & Beverages: **86.06%**

## Dashboard Design Notes

* Display the 90% SLA target as a reference line on compliance charts.  
* Show compliance percentages as data labels.  
* Use red to highlight segments below the target and green for segments meeting or exceeding it.  
* Sort cluster and category charts from lowest to highest compliance.  
* Keep the dashboard simple and easy for regional operations heads to interpret.

## Key Operational Takeaway

Overall SLA compliance is **84.26%**, below the 90% target. Evening operations have the weakest compliance at **70.26%**. Whitefield in Bengaluru and the Fruits & Vegetables category also require operational attention.

## **C2. Dashboard Interactivity**

### **1\. City Filter**

* **Filter Name:** City  
* **Field:** `city`  
* **Filter Type:** Single-value dropdown (Bengaluru / Mumbai).  
* **Apply To:** All five worksheets using the same data source.  
* **Purpose:** Allows regional operations heads to view overall, weekly, day-part, cluster, and category compliance for a selected city.

### **2\. Top-N Parameter**

* **Parameter Name:** Top N Clusters  
* **Data Type:** Integer  
* **Current Value:** 5  
* **Minimum Value:** 3  
* **Maximum Value:** 8  
* **Step Size:** 1  
* **Purpose:** Limits the cluster chart to the top N clusters with the highest excess late orders.

**Calculation:**

Excess Late Orders \= Actual Late Orders − (Total Orders × Overall Late Rate)

**Implementation:**

1. Create an integer parameter named `Top N Clusters`.  
2. Set the current value to 5, with a minimum of 3 and maximum of 8\.  
3. Create a rank calculation to rank clusters by excess late orders in descending order.  
4. Filter the cluster chart to display only clusters where rank is less than or equal to the Top N parameter.  
5. Display the parameter control so users can change the number of clusters shown.

**Current Top 5 Clusters by Excess Late Orders:**

| City | Cluster | Excess Late Orders |
| ----- | ----- | ----- |
| Bengaluru | Whitefield | 242.85 |
| Mumbai | Lower Parel | 21.03 |
| Mumbai | Andheri West | 15.74 |
| Mumbai | Powai | 14.69 |
| Mumbai | Bandra | 13.43 |

### **3\. Dashboard Annotations**

**A. Mark Annotation – Overall SLA Compliance**

* **Worksheet:** Overall SLA Compliance  
* **Annotation Type:** Mark  
* **Values Referenced:** Overall compliance \= 84.26%; Target \= 90%.  
* **Exact Annotation Text:** "Overall SLA compliance is 84.26%, which is 5.74 percentage points below the 90% target."

**B. Point Annotation – Day-Part Compliance**

* **Worksheet:** Day-Part Compliance  
* **Annotation Type:** Point  
* **Values Referenced:** Evening compliance \= 70.26%.  
* **Exact Annotation Text:** "Evening is the weakest day-part, with compliance of only 70.26%, significantly below the 90% target."

**C. Area Annotation – Weekly Compliance**

* **Worksheet:** Weekly Compliance  
* **Annotation Type:** Area  
* **Values Referenced:** Week 1 \= 86.51%; Week 4 \= 81.26%.  
* **Exact Annotation Text:** "Weekly SLA compliance declined by 5.25 percentage points from Week 1 to Week 4\. All four weeks remained below the 90% target."

## **C3. Dashboard Layout and Refresh**

### **1\. Dashboard Layout**

**Canvas Size:** 1200 × 768 pixels

**Component Placement Order:**			

| Order | Dashboard Component | Position / Placement | Reason |
| :---- | :---- | :---- | ----- |
| 1 | Dashboard Title | Top section | Introduces the dashboard and its purpose. |
| 2 | City Filter and Top-N Parameter | Below the title | Allows users to select a city and control the number of clusters displayed. |
| 3 | Overall SLA Compliance | Upper-left section | Provides an immediate view of overall performance against the 90% target. |
| 4 | Weekly Compliance | Upper-right section | Shows weekly performance trends and highlights changes over time. |
| 5 | Day-Part Compliance | Middle-left section | Identifies the time period with the highest delivery delays. |
| 6 | Cluster Compliance | Middle-right section | Highlights underperforming store clusters using the Top-N parameter. |
| 7 | Category Compliance | Bottom section | Shows which product categories have lower delivery compliance. |
| 8 | Key Operational Takeaway | Footer section | Summarises the major findings and priority areas for improvement. |

**Reason for Layout Order:**

The dashboard follows a top-to-bottom flow, starting with overall performance and then presenting weekly trends and operational breakdowns. This helps regional heads understand the overall situation before identifying specific areas requiring improvement.

### **2\. Dashboard Refresh Frequency**

**Recommended Refresh Frequency:** Daily refresh (once every 24 hours).

**Reason:**

* Daily refresh provides sufficiently updated delivery performance information for regional operations reviews.  
* It allows the data team to clean, validate, and process order records before updating the dashboard.  
* Real-time refresh would require continuous data processing, frequent database queries, and additional infrastructure resources.  
* The additional infrastructure and maintenance costs of real-time updates are not justified for a dashboard primarily used for daily and periodic operational reviews.

**Final Recommendation:**

Use a scheduled daily refresh to maintain a balance between data freshness, reporting accuracy, and operational cost.

