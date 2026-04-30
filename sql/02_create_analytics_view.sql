-- Создание аналитической витрины на уровне товарной позиции заказа
-- Одна строка = одна товарная позиция в заказе
CREATE OR REPLACE VIEW olist.order_items_analytics AS
WITH payments_agg AS (
    SELECT
        order_id,
        SUM(payment_value) AS payment_value
    FROM olist.payments
    GROUP BY order_id
),
reviews_agg AS (
    SELECT
        order_id,
        AVG(review_score) AS review_score
    FROM olist.reviews
    GROUP BY order_id
)
SELECT
    o.order_id,
    o.customer_id,
    c.customer_unique_id,
    c.customer_city,
    c.customer_state,
    o.order_status,
    o.order_purchase_timestamp,
    o.order_approved_at,
    o.order_delivered_carrier_date,
    o.order_delivered_customer_date,
    o.order_estimated_delivery_date,
    oi.order_item_id,
    oi.product_id,
    oi.seller_id,
    oi.price,
    oi.freight_value,
    p.product_category_name,
    ct.product_category_name_english,
    s.seller_city,
    s.seller_state,
    pa.payment_value,
    ra.review_score
FROM olist.orders o
LEFT JOIN olist.customers c
    ON o.customer_id = c.customer_id
LEFT JOIN olist.order_items oi
    ON o.order_id = oi.order_id
LEFT JOIN olist.products p
    ON oi.product_id = p.product_id
LEFT JOIN olist.category_translation ct
    ON p.product_category_name = ct.product_category_name
LEFT JOIN olist.sellers s
    ON oi.seller_id = s.seller_id
LEFT JOIN payments_agg pa
    ON o.order_id = pa.order_id
LEFT JOIN reviews_agg ra
    ON o.order_id = ra.order_id;

SELECT *
FROM olist.order_items_analytics
LIMIT 10;

SELECT
    COUNT(*) AS rows_count,
    COUNT(DISTINCT order_id) AS orders_count,
    COUNT(DISTINCT customer_unique_id) AS customers_count
FROM olist.order_items_analytics;

SELECT
    COUNT(*) AS rows_count,
    COUNT(DISTINCT order_id) AS unique_orders
FROM olist.order_items_analytics;

SELECT
    COUNT(*) AS rows_count,
    COUNT(DISTINCT order_id) AS unique_orders
FROM olist.order_items;