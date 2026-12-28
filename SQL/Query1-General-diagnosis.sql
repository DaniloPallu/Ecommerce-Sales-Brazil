Select
(Select count(*) from dbo.olist_customers_dataset) as Total_Customers,
(Select count(*) from dbo.olist_orders_dataset) as Total_Orders,
(Select count(*) from dbo.olist_sellers_dataset) as Total_Sellers,
(Select ROUND(AVG(payment_value), 2) FROM dbo.olist_order_payments_dataset) as Medium_Ticket