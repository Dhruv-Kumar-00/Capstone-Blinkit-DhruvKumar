-- Question: How does SLA compliance change across the four weeks?
SELECT
    CASE CAST(STRFTIME('%W', order_ts) AS INTEGER)
        WHEN 44 THEN 'Week 1'
        WHEN 45 THEN 'Week 2'
        WHEN 46 THEN 'Week 3'
        WHEN 47 THEN 'Week 4'
    END AS week,

    COUNT(*) AS total_delivered_orders,

    SUM(
        CASE
            WHEN delivery_minutes <= 10 THEN 1
            ELSE 0
        END
    ) AS compliant_orders,

    ROUND(
        100.0 * SUM(
            CASE
                WHEN delivery_minutes <= 10 THEN 1
                ELSE 0
            END
        ) / COUNT(*),
        2
    ) AS sla_compliance_percentage

FROM orders

WHERE LOWER(TRIM(status)) = 'delivered'
  AND delivery_minutes IS NOT NULL
  AND STRFTIME('%W', order_ts) IS NOT NULL
  AND CAST(STRFTIME('%W', order_ts) AS INTEGER)
      BETWEEN 44 AND 47

GROUP BY STRFTIME('%W', order_ts)

ORDER BY STRFTIME('%W', order_ts);
