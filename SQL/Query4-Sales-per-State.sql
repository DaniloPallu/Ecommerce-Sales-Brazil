-- 04. Pedidos, receita e ticket medio por estado do cliente (sem frete)
-- Soma os itens por pedido antes do JOIN, para cada pedido contar uma vez so
WITH Order_Items AS (
    SELECT order_id, SUM(price) AS Order_Value
    FROM dbo.olist_order_items_dataset
    GROUP BY order_id
)
SELECT
    c.customer_state,
    COUNT(*)                                   AS Total_Orders,
    CAST(SUM(oi.Order_Value) AS DECIMAL(14,2)) AS Total_Revenue,
    CAST(AVG(oi.Order_Value) AS DECIMAL(10,2)) AS Average_Ticket
FROM dbo.olist_orders_dataset AS o
INNER JOIN dbo.olist_customers_dataset AS c
    ON o.customer_id = c.customer_id
INNER JOIN Order_Items AS oi
    ON o.order_id = oi.order_id
GROUP BY c.customer_state
ORDER BY Total_Revenue DESC;
