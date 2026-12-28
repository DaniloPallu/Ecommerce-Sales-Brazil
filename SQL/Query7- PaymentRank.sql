-- 07. Valor total, participacao e valor medio por forma de pagamento
SELECT
    payment_type,
    COUNT(*)                                 AS Total_Payments,
    CAST(SUM(payment_value) AS DECIMAL(14,2)) AS Total_Value,
    CAST(SUM(payment_value) * 100.0 / SUM(SUM(payment_value)) OVER () AS DECIMAL(10,1)) AS Percentage_Value,
    CAST(AVG(payment_value) AS DECIMAL(10,2)) AS Average_Payment
FROM dbo.olist_order_payments_dataset
WHERE payment_type <> 'not_defined'
GROUP BY payment_type
ORDER BY Total_Value DESC;
