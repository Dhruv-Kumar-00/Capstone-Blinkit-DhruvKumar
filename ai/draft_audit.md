## **D2 – Review of AI-generated claims**

| \# | Claim | Correct statement / figure | Error type |
| ----- | ----- | ----- | ----- |
| 1 | “The file holds 20,702 orders from 2 to 29 November 2026.” | The raw file has 20,702 rows dated 2–29 November 2026, but includes 30 test orders. The cleaned operational dataset has **20,672 orders**. | Data-quality oversight |
| 2 | “Mumbai delivered 3,380 orders.” | The raw file contains multiple spellings of Mumbai (`Mumbai`, `mumbai`, and `Mumbai` ). After standardising city names and excluding test orders, Mumbai has **10,052 delivered orders**. The figure 3,380 counts only one spelling. | Incomplete grouping / inconsistent categories |
| 3 | “Average customer satisfaction is 4.2 out of 5 across all clusters.” | Customer satisfaction cannot be calculated because the dataset has no customer rating or satisfaction column. | Fabricated metric |
| 4 | “The average delivery takes 7.7 minutes, so the 10-minute promise is met for almost every order.” | The average delivery time is approximately **7.7 minutes**, but only **84.26%** of delivered orders meet the 10-minute SLA. Around **15.74%** are late. An average does not show how many individual orders meet the SLA. | Misleading interpretation |
| 5 | “The fastest delivery took 1.0 minute, a new record.” | The 1.0-minute minimum belongs to test orders. After excluding test orders, the fastest delivery is **2.6 minutes**. A “new record” also cannot be established without historical comparison data. | Failure to exclude test data / unsupported historical claim |
| 6 | “Compliance fell from 86.5% in week 1 to 81.3% in week 4, a 12-point drop.” | Compliance fell from **86.51% to 81.26%**, a decrease of **5.25 percentage points**, not 12\. | Calculation error |
| 7 | “Late deliveries are caused by a shortage of riders.” | The dataset does not contain rider availability or staffing information. It cannot establish that rider shortages caused late deliveries. | Unsupported causal claim |
| 8 | “Delays are skyrocketing everywhere, so the worst cluster should be closed.” | The data does not show that delays are increasing everywhere. Whitefield is the weakest cluster, with **74.46% compliance**, but this alone does not justify closing it. Further operational investigation is needed. | Overgeneralisation / unsupported recommendation |

## **Queries and Pandas checks**

These are the checks you can include as evidence for each claim.

**1\. Check raw row count and date range**

```sql
SELECT
    COUNT(*) AS total_rows,
    MIN(order_ts) AS first_order_date,
    MAX(order_ts) AS last_order_date
FROM orders_raw;

```

**Check the test orders:** 

```sql
SELECT COUNT(*) AS test_orders
FROM orders_raw
WHERE LOWER(TRIM(city)) = 'test';

```

**2\. Count Mumbai delivered orders after standardising city names**

```sql
SELECT COUNT(*) AS mumbai_delivered_orders
FROM orders_raw
WHERE LOWER(TRIM(city)) = 'mumbai'
  AND LOWER(TRIM(status)) = 'delivered';

```

**3\. Check whether a satisfaction column exists** 

```py
print(df.columns.tolist())
```

There is no customer satisfaction or rating column. 

**4\. Check average delivery time and SLA compliance** 

```py
delivered = df[df['status'].str.lower() == 'delivered']

print(delivered['delivery_minutes'].mean())

compliance = (
    delivered['delivery_minutes'].le(10).mean() * 100
)
print(compliance)

```

For the cleaned operational dataset, use the cleaned data rather than the raw file. 

**5\. Find the fastest delivery after excluding test orders** 

```py
operational = df[
    df['city'].str.strip().str.lower() != 'test'
]

delivered = operational[
    operational['status'].str.lower() == 'delivered'
]

print(delivered['delivery_minutes'].min())
```

**6\. Verify the weekly percentage-point change** 

```py
drop = 86.51 - 81.26
print(drop)

```

Output: `5.25` 

**7\. Check whether rider availability data exists** 

```py
print(df.columns.tolist())
```

There is no rider availability or rider shortage column. 

**8\. Check cluster-level compliance** 

Use the cluster analysis output: 

```sql
SELECT
    city,
    cluster,
    COUNT(*) AS total_orders,
    SUM(CASE WHEN delivery_minutes > 10 THEN 1 ELSE 0 END)
        AS late_orders,
    ROUND(
        100.0 * SUM(CASE WHEN delivery_minutes <= 10 THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS compliance
FROM orders_clean
WHERE LOWER(status) = 'delivered'
GROUP BY city, cluster
ORDER BY compliance ASC;

```

This identifies weak-performing clusters, but does not establish that delays are increasing everywhere or that a cluster should be closed. 