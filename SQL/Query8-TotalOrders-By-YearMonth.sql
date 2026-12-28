SELECT 
YEAR(Order_purchase_timestamp) as Order_Year,
MONTH(Order_purchase_timestamp) as Order_Month,
COUNT(DISTINCT o.order_id) AS total_orders,
SUM(p.payment_value) as Total_Money_Spended
FROM dbo.olist_orders_dataset as o
LEFT JOIN dbo.olist_order_items_dataset as oi
ON o.order_id = oi.order_id
LEFT JOIN dbo.olist_order_payments_dataset as p
ON oi.order_id = p.order_id
WHERE payment_value is not null
GROUP BY
YEAR(Order_purchase_timestamp),
MONTH(Order_purchase_timestamp) 
ORDER BY
order_year,
order_month