
-- Question: Does an index on cluster improve the query plan
-- when counting orders for the Whitefield cluster?

-- STEP 1: Query plan before creating the index
EXPLAIN QUERY PLAN
SELECT COUNT(*)
FROM orders_clean
WHERE cluster = 'Whitefield';


-- STEP 2: Create an index on cluster
CREATE INDEX idx_orders_cluster
ON orders_clean(cluster);


-- STEP 3: Query plan after creating the index
EXPLAIN QUERY PLAN
SELECT COUNT(*)
FROM orders_clean
WHERE cluster = 'Whitefield';



