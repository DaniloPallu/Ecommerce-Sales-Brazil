-- 03. Itens vendidos, receita e preco medio por categoria (sem frete)
SELECT
    COALESCE(p.product_category_name, 'sem_categoria') AS Category,
    COUNT(*)                                           AS Items_Sold,
    CAST(SUM(oi.price) AS DECIMAL(14,2))               AS Total_Revenue,
    CAST(AVG(oi.price) AS DECIMAL(10,2))               AS Average_Item_Price
FROM dbo.olist_order_items_dataset AS oi
LEFT JOIN dbo.olist_products_dataset AS p
    ON oi.product_id = p.product_id
GROUP BY COALESCE(p.product_category_name, 'sem_categoria')
ORDER BY Total_Revenue DESC;
