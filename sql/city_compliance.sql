-- Question: What is the SLA compliance for each city?
SELECT
    city,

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

GROUP BY city

ORDER BY sla_compliance_percentage DESC;
