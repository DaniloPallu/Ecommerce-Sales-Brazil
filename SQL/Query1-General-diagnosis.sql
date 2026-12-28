-- 01. Visao geral da base
-- Ticket medio por PEDIDO: um pedido pode ter varios pagamentos, por isso soma antes da media
WITH Order_Payments AS (
    SELECT order_id, SUM(payment_value) AS Order_Value
    FROM dbo.olist_order_payments_dataset
    GROUP BY order_id
)
SELECT
    (SELECT COUNT(DISTINCT customer_unique_id) FROM dbo.olist_customers_dataset) AS Unique_Customers,
    (SELECT COUNT(*) FROM dbo.olist_orders_dataset)                              AS Total_Orders,
    (SELECT COUNT(*) FROM dbo.olist_sellers_dataset)                             AS Total_Sellers,
    (SELECT CAST(AVG(Order_Value) AS DECIMAL(10,2)) FROM Order_Payments)         AS Average_Ticket;
