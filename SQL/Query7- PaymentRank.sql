SELECT 
payment_type,
SUM(payment_value) as Total_Type_Payment,
ROUND(AVG(payment_value),2) as AVG_Payment_Type
FROM dbo.olist_order_payments_dataset
Group By payment_type
Order by AVG_Payment_Type DESC