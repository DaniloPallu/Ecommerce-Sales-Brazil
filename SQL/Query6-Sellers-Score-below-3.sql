SELECT 
    s.seller_id,
    ROUND(AVG(r.review_score), 2)  AS seller_score,
    COUNT(o.order_id)              AS total_orders
FROM dbo.olist_orders_dataset AS o
LEFT JOIN dbo.olist_order_items_dataset AS oi
    ON o.order_id = oi.order_id
LEFT JOIN dbo.olist_sellers_dataset AS s
    ON oi.seller_id = s.seller_id
LEFT JOIN dbo.olist_order_reviews_dataset AS r
    ON oi.order_id = r.order_id
WHERE s.seller_id IS NOT NULL
GROUP BY s.seller_id
HAVING AVG(r.review_score) < 4
ORDER BY seller_score