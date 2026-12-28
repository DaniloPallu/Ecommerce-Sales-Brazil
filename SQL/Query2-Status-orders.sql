Select
order_status,
COUNT(Order_status) Total_Order_Status,
CAST(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM olist_orders_dataset) AS DECIMAL (10,2)) as Percentage_Status
from olist_orders_dataset
GROUP BY order_status
ORDER BY order_status