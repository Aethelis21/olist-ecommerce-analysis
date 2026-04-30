-- Продажи по штатам клиентов

SELECT
    customer_state,
    ROUND(SUM(price), 2) AS revenue,
    COUNT(DISTINCT order_id) AS orders_count,
    COUNT(DISTINCT customer_unique_id) AS customers_count,
    ROUND(AVG(review_score), 2) AS avg_review_score
FROM olist.order_items_analytics
GROUP BY customer_state
ORDER BY revenue DESC;