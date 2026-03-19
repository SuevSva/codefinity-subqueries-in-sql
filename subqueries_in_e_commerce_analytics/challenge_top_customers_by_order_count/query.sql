SELECT c.customer_id, c.name,
 (
    SELECT COUNT(*) AS total_order
    FROM orders o
    WHERE o.customer_id = c.customer_id
    GROUP BY o.customer_id
    

) AS order_count
FROM customers c 
ORDER BY order_count DESC, c.customer_id
LIMIT 3
