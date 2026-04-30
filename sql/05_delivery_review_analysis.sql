-- Влияние задержки доставки на оценку клиента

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