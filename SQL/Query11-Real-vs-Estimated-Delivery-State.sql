-- 11. Prazo real x prazo estimado e percentual de atraso por estado
SELECT
    c.customer_state,
    COUNT(*) AS Delivered_Orders,
    CAST(AVG(DATEDIFF(DAY, o.order_purchase_timestamp, o.order_delivered_customer_date) * 1.0) AS DECIMAL(10,1)) AS Avg_Real_Days,
    CAST(AVG(DATEDIFF(DAY, o.order_purchase_timestamp, o.order_estimated_delivery_date) * 1.0) AS DECIMAL(10,1)) AS Avg_Estimated_Days,
    CAST(SUM(CASE
                WHEN CAST(o.order_delivered_customer_date AS DATE) > CAST(o.order_estimated_delivery_date AS DATE)
                THEN 1 ELSE 0
             END) * 100.0 / COUNT(*) AS DECIMAL(10,1)) AS Percentage_Late
FROM dbo.olist_orders_dataset AS o
INNER JOIN dbo.olist_customers_dataset AS c
    ON o.customer_id = c.customer_id
WHERE o.order_delivered_customer_date IS NOT NULL
GROUP BY c.customer_state
ORDER BY Percentage_Late DESC;
