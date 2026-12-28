-- 02. Quantidade e percentual de pedidos por status
SELECT
    order_status,
    COUNT(*) AS Total_Orders,
    CAST(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM dbo.olist_orders_dataset) AS DECIMAL(10,2)) AS Percentage_Status
FROM dbo.olist_orders_dataset
GROUP BY order_status
ORDER BY Total_Orders DESC;
