SELECT 
c.customer_state,
COUNT(o.order_id) as Total_Order_State,
ROUND(AVG(oi.price),2) as Ticket_Medium_State
from olist_customers_dataset as c
LEFT JOIN olist_orders_dataset as o
ON c.customer_id = o.customer_id
LEFT JOIN olist_order_items_dataset as oi
ON o.order_id = oi.order_id
GROUP BY customer_state
ORDER BY Ticket_Medium_State DESC
