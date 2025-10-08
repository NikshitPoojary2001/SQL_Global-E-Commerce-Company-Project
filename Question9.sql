-- 9. Second Highest Monthly Revenue: Determine the total revenue for each month and find the second-highest monthly 
--    revenue value. You should not hard-code the month name or year.alter

SELECT DISTINCT monthly.revenue AS second_highest_revenue
FROM (
    SELECT 
        DATE_FORMAT(o.order_date, '%Y-%m') AS ym,
        SUM(oi.quantity * oi.price_per_unit) AS revenue
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
) AS monthly
WHERE monthly.revenue < (
    SELECT MAX(revenue)
    FROM (
        SELECT 
            DATE_FORMAT(o.order_date, '%Y-%m') AS ym,
            SUM(oi.quantity * oi.price_per_unit) AS revenue
        FROM orders o
        JOIN order_items oi ON o.order_id = oi.order_id
        GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
    ) AS all_months
)
ORDER BY monthly.revenue DESC
LIMIT 1;


