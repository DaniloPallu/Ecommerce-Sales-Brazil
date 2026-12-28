SELECT 
c.customer_state,
ROUND(AVG(DATEDIFF(DAY, o.order_purchase_timestamp, o.order_delivered_customer_date)), 0) as AVG_Days_To_Deliver_State
FROM olist_orders_dataset as o
LEFT JOIN olist_customers_dataset as c
ON o.customer_id = c.customer_id
WHERE order_purchase_timestamp is not null AND order_delivered_customer_date is not null
GROUP BY c.customer_state
ORDER BY AVG_Days_To_Deliver_State DESC