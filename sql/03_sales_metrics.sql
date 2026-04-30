
-- Базовые метрики
SELECT
    COUNT(DISTINCT order_id) AS orders_count,
    COUNT(DISTINCT customer_unique_id) AS customers_count,
    COUNT(order_item_id) AS items_count,
    ROUND(SUM(price), 2) AS revenue,
    ROUND(SUM(price) / COUNT(DISTINCT order_id), 2) AS avg_order_value
FROM olist.order_items_analytics;

-- Выручка по месяцам
SELECT
    DATE_TRUNC('month', order_purchase_timestamp)::date AS order_month,
    ROUND(SUM(price), 2) AS revenue,
    COUNT(DISTINCT order_id) AS orders_count,
    COUNT(DISTINCT customer_unique_id) AS customers_count,
    ROUND(SUM(price) / COUNT(DISTINCT order_id), 2) AS avg_order_value
FROM olist.order_items_analytics
WHERE order_status = 'delivered'
GROUP BY DATE_TRUNC('month', order_purchase_timestamp)::date
ORDER BY order_month;

-- Топ категорий по выручке
SELECT
    COALESCE(product_category_name_english, product_category_name) AS category,
    ROUND(SUM(price), 2) AS revenue,
    COUNT(DISTINCT order_id) AS orders_count,
    COUNT(order_item_id) AS items_count,
    ROUND(AVG(price), 2) AS avg_price
FROM olist.order_items_analytics
WHERE product_category_name IS NOT NULL
GROUP BY COALESCE(product_category_name_english, product_category_name)
ORDER BY revenue DESC
LIMIT 10;


--Проверка гипотезы про задержку и оценку
SELECT
    CASE
        WHEN order_delivered_customer_date > order_estimated_delivery_date
            THEN 'delayed'
        ELSE 'not_delayed'
    END AS delivery_status,
    COUNT(DISTINCT order_id) AS orders_count,
    ROUND(AVG(review_score), 2) AS avg_review_score,
    ROUND(AVG(order_delivered_customer_date::date - order_estimated_delivery_date::date), 2) AS avg_delay_days
FROM olist.order_items_analytics
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL
  AND order_estimated_delivery_date IS NOT NULL
  AND review_score IS NOT NULL
GROUP BY
    CASE
        WHEN order_delivered_customer_date > order_estimated_delivery_date
            THEN 'delayed'
        ELSE 'not_delayed'
    END;