# **E3 – Indexing and Query Performance**

## **Objective**

To examine whether creating an index on the `cluster` column improves the execution plan for finding the number of orders in the Whitefield cluster.

## **1\. Before Creating the Index**

**SQL Query:**

```sql
EXPLAIN QUERY PLAN
SELECT COUNT(*)
FROM orders_clean
WHERE cluster = 'Whitefield';
```

**Observed query plan:**

```sql
id
3
parent
0
notused
216
detail
SCAN orders_clean

```

**Observation:** The query plan shows a table scan (`SCAN orders_clean`). SQLite examines the table to find matching Whitefield records.

## **2\. Creating the Index**

```sql
CREATE INDEX idx_orders_cluster
ON orders_clean(cluster);
```

## **3\. After Creating the Index**

**SQL Query:**

```sql
EXPLAIN QUERY PLAN
SELECT COUNT(*)
FROM orders_clean
WHERE cluster = 'Whitefield';
```

**Observed query plan:**

```sql
id
3
parent
0
notused
53
detail
SEARCH orders_clean USING COVERING INDEX idx_orders_cluster (cluster=?)


```

**Observation:** Record whether SQLite uses `idx_orders_cluster` to search for matching records.

## **4\. Comparison and Findings**

* **What changed:** The query plan may change from a full table scan to an index search.  
* **What did not change:** The SQL query and the number of matching Whitefield orders remain unchanged.  
* **Index cost:** The index consumes additional storage and requires maintenance when records are inserted, updated, or deleted. Creating it also takes time.

## **Conclusion**

An index can make searches on frequently queried columns more efficient. However, its benefit depends on the query, dataset size, and SQLite's chosen execution plan. Indexing should be balanced against storage and maintenance costs.

