-- 06. Vendedores com nota media abaixo de 3 e pelo menos 10 pedidos avaliados
-- Cada pedido conta uma vez por vendedor, mesmo com varios itens ou avaliacoes
WITH Order_Reviews AS (
    SELECT order_id, AVG(review_score * 1.0) AS Order_Score
    FROM dbo.olist_order_reviews_dataset
    GROUP BY order_id
),
Seller_Orders AS (
    SELECT DISTINCT seller_id, order_id
    FROM dbo.olist_order_items_dataset
)
SELECT
    so.seller_id,
    COUNT(*)                                   AS Reviewed_Orders,
    CAST(AVG(r.Order_Score) AS DECIMAL(10,2))  AS Seller_Score
FROM Seller_Orders AS so
INNER JOIN Order_Reviews AS r
    ON so.order_id = r.order_id
GROUP BY so.seller_id
HAVING AVG(r.Order_Score) < 3
   AND COUNT(*) >= 10
ORDER BY Seller_Score, Reviewed_Orders DESC;
