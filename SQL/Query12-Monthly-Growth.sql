-- 12. Crescimento do valor pago em relacao ao mes anterior
-- Periodo: jan/2017 a ago/2018, porque os meses das pontas estao incompletos
WITH Monthly_Sales AS (
    SELECT
        YEAR(o.order_purchase_timestamp)  AS Order_Year,
        MONTH(o.order_purchase_timestamp) AS Order_Month,
        SUM(p.payment_value)              AS Total_Paid
    FROM dbo.olist_orders_dataset AS o
    INNER JOIN dbo.olist_order_payments_dataset AS p
        ON o.order_id = p.order_id
    WHERE o.order_purchase_timestamp >= '20170101'
      AND o.order_purchase_timestamp <  '20180901'
    GROUP BY YEAR(o.order_purchase_timestamp), MONTH(o.order_purchase_timestamp)
),
With_Previous AS (
    SELECT
        Order_Year,
        Order_Month,
        Total_Paid,
        LAG(Total_Paid) OVER (ORDER BY Order_Year, Order_Month) AS Previous_Month
    FROM Monthly_Sales
)
SELECT
    Order_Year,
    Order_Month,
    CAST(Total_Paid AS DECIMAL(14,2))     AS Total_Paid,
    CAST(Previous_Month AS DECIMAL(14,2)) AS Previous_Month,
    CAST((Total_Paid - Previous_Month) * 100.0 / NULLIF(Previous_Month, 0) AS DECIMAL(10,1)) AS Growth_Percentage
FROM With_Previous
ORDER BY Order_Year, Order_Month;
