-- 08. Pedidos e valor pago por mes
-- Nao usa a tabela de itens: juntar itens com pagamentos repetia valores e inflava o total em 28%
SELECT
    YEAR(o.order_purchase_timestamp)             AS Order_Year,
    MONTH(o.order_purchase_timestamp)            AS Order_Month,
    COUNT(DISTINCT o.order_id)                   AS Total_Orders,
    CAST(SUM(p.payment_value) AS DECIMAL(14,2))  AS Total_Paid
FROM dbo.olist_orders_dataset AS o
INNER JOIN dbo.olist_order_payments_dataset AS p
    ON o.order_id = p.order_id
GROUP BY YEAR(o.order_purchase_timestamp), MONTH(o.order_purchase_timestamp)
ORDER BY Order_Year, Order_Month;
