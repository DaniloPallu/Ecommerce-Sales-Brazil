SELECT TOP 10
    p.product_id,
    COUNT(DISTINCT oi.order_id)                          AS TOTAL_Sales,
    ROUND(AVG(oi.price), 2)                              AS AVG_Price,
    ROUND(SUM(oi.freight_value), 2)                      AS TOTAL_Freight,
    ROUND(SUM(oi.price), 2)                              AS TOTAL_Revenue,
    CAST(
        SUM(oi.freight_value) * 100.0 / 
        NULLIF(SUM(oi.price), 0) 
    AS DECIMAL(10,2))                                    AS PERCENTAGE_freight
FROM olist_products_dataset AS p
LEFT JOIN olist_order_items_dataset AS oi
    ON p.product_id = oi.product_id
GROUP BY p.product_id
ORDER BY Total_Revenue DESC