SELECT 
    e.first_name || ' ' || e.last_name AS full_name,
    e.title AS job_title,
    ROUND((SUM(od.unit_price * od.quantity))::NUMERIC, 2) AS total_sales_amount_excluding_discount,
    COUNT(DISTINCT o.order_id) AS total_number_of_unique_orders,
    COUNT(o.order_id) AS total_number_of_orders,
    ROUND((AVG(od.unit_price * od.quantity))::NUMERIC, 2) AS average_product_amount_excluding_discount,
    ROUND((SUM(od.unit_price * od.quantity) / COUNT(DISTINCT o.order_id))::NUMERIC, 2) AS average_order_amount_excluding_discount,
    ROUND((SUM(od.unit_price * od.quantity * od.discount))::NUMERIC, 2) AS total_discount_amount,
    ROUND((SUM(od.unit_price * od.quantity * (1 - od.discount)))::NUMERIC, 2) AS total_sales_amount_including_discount,
    ROUND(((SUM(od.unit_price * od.quantity * od.discount) / SUM(od.unit_price * od.quantity)) * 100)::NUMERIC, 2) AS total_discount_percentage
FROM employees e
LEFT JOIN orders o ON e.employee_id = o.employee_id
LEFT JOIN order_details od ON o.order_id = od.order_id
GROUP BY e.employee_id, e.first_name, e.last_name, e.title
ORDER BY total_sales_amount_including_discount DESC;
