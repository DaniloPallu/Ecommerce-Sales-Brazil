-- 05. Prazo medio de entrega por estado, em dias
-- "* 1.0" evita a media inteira do SQL Server, que descarta as casas decimais
SELECT
    c.customer_state,
    COUNT(*) AS Delivered_Orders,
    CAST(AVG(DATEDIFF(DAY, o.order_purchase_timestamp, o.order_delivered_customer_date) * 1.0)
        AS DECIMAL(10,1)) AS Avg_Days_To_Deliver
FROM dbo.olist_orders_dataset AS o
INNER JOIN dbo.olist_customers_dataset AS c
    ON o.customer_id = c.customer_id
WHERE o.order_delivered_customer_date IS NOT NULL
GROUP BY c.customer_state
ORDER BY Avg_Days_To_Deliver DESC;
