CREATE INDEX idx_orders_client ON opt_orders(client_id);
CREATE INDEX idx_orders_product ON opt_orders(product_id);
CREATE INDEX idx_clients_status ON opt_clients(status);
CREATE INDEX idx_reviews_product ON opt_reviews(product_id);
CREATE INDEX idx_reviews_rating ON opt_reviews(rating);

SET enable_seqscan = off;
SET enable_hashjoin = on;
SET random_page_cost = 1.1;
SET work_mem = '64MB';

explain analyze
WITH filtered_clients AS (
    SELECT id, status
    FROM opt_clients
    WHERE status = 'active'
),
filtered_orders AS (
    SELECT order_id, client_id, product_id
    FROM opt_orders
    WHERE order_date >= CURRENT_DATE - INTERVAL '2 years'
),
filtered_reviews AS (
    SELECT review_id, product_id, rating
    FROM opt_reviews
    WHERE rating >= 3
),
joined AS (
    SELECT
        c.status,
        o.product_id,
        r.review_id,
        r.rating
    FROM filtered_clients c
    JOIN filtered_orders o ON o.client_id = c.id
    JOIN filtered_reviews r ON r.product_id = o.product_id
)
SELECT
    p.product_name,
    j.status,
    COUNT(j.review_id) AS reviews_count,
    AVG(j.rating) AS avg_rating
FROM joined j
JOIN opt_products p ON p.product_id = j.product_id
GROUP BY p.product_name, j.status;