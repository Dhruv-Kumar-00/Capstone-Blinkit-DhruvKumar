-- Question: What is the overall 10-minute delivery SLA compliance across all delivered orders?
SELECT
    COUNT(*) AS total_delivered_orders,
    SUM(CASE WHEN delivery_minutes <= 10 THEN 1 ELSE 0 END) AS compliant_orders,
    ROUND(
        100.0 * SUM(CASE WHEN delivery_minutes <= 10 THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS sla_compliance_percentage
FROM orders
WHERE LOWER(TRIM(status)) = 'delivered'
  AND delivery_minutes IS NOT NULL;
