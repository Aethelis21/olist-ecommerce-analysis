-- Топ товарных категорий по выручке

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
