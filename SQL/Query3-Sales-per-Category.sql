SELECT 
p.product_category_name,
COUNT (oi.order_id) as Total_sales,
ROUND(SUM(oi.price),2) as Total_revenue,
ROUND(SUM(oi.price) / COUNT(oi.order_id), 2) AS medium_ticket
from olist_order_items_dataset as oi
LEFT JOIN olist_products_dataset as p
ON oi.product_id = p.product_id
LEFT JOIN olist_orders_dataset as o
on oi.order_id = o.order_id
GROUP BY p.product_category_name
ORDER BY Total_revenue DESC
