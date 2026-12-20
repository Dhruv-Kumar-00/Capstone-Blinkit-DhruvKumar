-- Question: Which cluster has the highest late-order rate?
WITH cluster_metrics AS (

    SELECT
        city,
        cluster,

        COUNT(*) AS total_orders,

        SUM(
            CASE
                WHEN delivery_minutes > 10 THEN 1
                ELSE 0
            END
        ) AS late_orders,

        ROUND(
            100.0 * SUM(
                CASE
                    WHEN delivery_minutes <= 10 THEN 1
                    ELSE 0
                END
            ) / COUNT(*),
            2
        ) AS compliance_percentage,

        1.0 * SUM(
            CASE
                WHEN delivery_minutes > 10 THEN 1
                ELSE 0
            END
        ) / COUNT(*) AS late_rate

    FROM orders

    WHERE LOWER(TRIM(status)) = 'delivered'
      AND delivery_minutes IS NOT NULL

    GROUP BY city, cluster
),

ranked_clusters AS (

    SELECT
        city,
        cluster,
        total_orders,
        late_orders,
        compliance_percentage,

        DENSE_RANK() OVER (
            PARTITION BY city
            ORDER BY late_rate DESC
        ) AS cluster_rank

    FROM cluster_metrics
)

SELECT
    city,
    cluster,
    total_orders,
    late_orders,
    compliance_percentage,
    cluster_rank

FROM ranked_clusters

ORDER BY city, cluster_rank;
