explain analyze
SELECT
    c.status,
    p.product_name,
    COUNT(r.review_id) AS reviews_count,
    AVG(r.rating) AS avg_rating
FROM opt_clients c
JOIN opt_orders o ON c.id = o.client_id
JOIN opt_products p ON p.product_id = o.product_id
JOIN opt_reviews r ON r.product_id = p.product_id
WHERE c.status IN (
    SELECT status FROM opt_clients
)
AND r.rating >= 1
GROUP BY c.status, p.product_name;