SELECT 
    c.category_name,
    CASE 
        WHEN p.unit_price < 20 THEN '1. Below $20'
        WHEN p.unit_price BETWEEN 20 AND 50 THEN '2. $20 - $50'
        ELSE '3. Over $50'
    END AS price_range,
    SUM(od.unit_price * od.quantity * (1 - od.discount))::INT AS total_amount,
    COUNT(DISTINCT o.order_id) AS volume_of_orders
FROM categories c
INNER JOIN products p ON c.category_id = p.category_id
INNER JOIN order_details od ON p.product_id = od.product_id
INNER JOIN orders o ON od.order_id = o.order_id
WHERE p.discontinued = 0
GROUP BY c.category_name, 
    CASE 
        WHEN p.unit_price < 20 THEN '1. Below $20'
        WHEN p.unit_price BETWEEN 20 AND 50 THEN '2. $20 - $50'
        ELSE '3. Over $50'
    END
ORDER BY c.category_name ASC, price_range ASC;

