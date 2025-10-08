-- 7. Customers with No Orders: List the email of customers who have never placed an order. Use a subquery or a LEFT JOIN.

SELECT cu.email
FROM customers cu
LEFT JOIN orders o ON cu.customer_id = o.customer_id
WHERE o.order_id IS NULL;
