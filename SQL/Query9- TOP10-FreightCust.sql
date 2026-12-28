-- 09. Os 10 produtos com maior receita e o peso do frete sobre o preco
SELECT TOP 10
    oi.product_id,
    COALESCE(p.product_category_name, 'sem_categoria') AS Category,
    COUNT(DISTINCT oi.order_id)                  AS Total_Orders,
    CAST(AVG(oi.price) AS DECIMAL(10,2))         AS Average_Price,
    CAST(SUM(oi.price) AS DECIMAL(14,2))         AS Total_Revenue,
    CAST(SUM(oi.freight_value) AS DECIMAL(14,2)) AS Total_Freight,
    CAST(SUM(oi.freight_value) * 100.0 / NULLIF(SUM(oi.price), 0) AS DECIMAL(10,2)) AS Percentage_Freight
FROM dbo.olist_order_items_dataset AS oi
LEFT JOIN dbo.olist_products_dataset AS p
    ON oi.product_id = p.product_id
GROUP BY oi.product_id, COALESCE(p.product_category_name, 'sem_categoria')
ORDER BY Total_Revenue DESC;
