-- 13. Quantas categorias concentram a receita? (curva de Pareto, sem frete)
WITH Category_Revenue AS (
    SELECT
        COALESCE(p.product_category_name, 'sem_categoria') AS Category,
        SUM(oi.price) AS Revenue
    FROM dbo.olist_order_items_dataset AS oi
    LEFT JOIN dbo.olist_products_dataset AS p
        ON oi.product_id = p.product_id
    GROUP BY COALESCE(p.product_category_name, 'sem_categoria')
)
SELECT
    ROW_NUMBER() OVER (ORDER BY Revenue DESC) AS Category_Rank,
    Category,
    CAST(Revenue AS DECIMAL(14,2)) AS Total_Revenue,
    CAST(SUM(Revenue) OVER (ORDER BY Revenue DESC ROWS UNBOUNDED PRECEDING) * 100.0
         / SUM(Revenue) OVER () AS DECIMAL(10,1)) AS Cumulative_Percentage
FROM Category_Revenue
ORDER BY Category_Rank;
