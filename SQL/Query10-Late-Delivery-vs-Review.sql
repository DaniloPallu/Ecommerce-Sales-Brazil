-- 10. O atraso na entrega derruba a avaliacao do cliente?
-- Atrasado = entregue em dia posterior a data estimada
WITH Order_Reviews AS (
    SELECT order_id, AVG(review_score * 1.0) AS Order_Score
    FROM dbo.olist_order_reviews_dataset
    GROUP BY order_id
),
Deliveries AS (
    SELECT
        order_id,
        CASE
            WHEN CAST(order_delivered_customer_date AS DATE) > CAST(order_estimated_delivery_date AS DATE)
            THEN 'Atrasado'
            ELSE 'No prazo'
        END AS Delivery_Status
    FROM dbo.olist_orders_dataset
    WHERE order_delivered_customer_date IS NOT NULL
)
SELECT
    d.Delivery_Status,
    COUNT(*) AS Reviewed_Orders,
    CAST(AVG(r.Order_Score) AS DECIMAL(10,2)) AS Average_Score,
    CAST(SUM(CASE WHEN r.Order_Score <= 2 THEN 1 ELSE 0 END) * 100.0 / COUNT(*) AS DECIMAL(10,1)) AS Percentage_Bad_Reviews
FROM Deliveries AS d
INNER JOIN Order_Reviews AS r
    ON d.order_id = r.order_id
GROUP BY d.Delivery_Status
ORDER BY Average_Score DESC;
