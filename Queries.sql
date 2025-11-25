--1. Select all users
SELECT * FROM users;

--2. Select specific columns
SELECT full_name, email FROM users;

--3. WHERE filtering
SELECT * FROM products WHERE price > 1000;

--4. ORDER BY
SELECT * FROM products ORDER BY price DESC;

--5. LIMIT
SELECT * FROM products LIMIT 5;

--6. BETWEEN
SELECT * FROM products WHERE price BETWEEN 500 AND 5000;

--7. IN
SELECT * FROM users WHERE user_id IN (1, 3, 5);

--8. LIKE
SELECT * FROM products WHERE name LIKE '%Laptop%';

--9. INNER JOIN (Orders with Users)
SELECT o.order_id, u.full_name, o.total_amount
FROM orders o
INNER JOIN users u ON o.user_id = u.user_id;

--10.LEFT JOIN (All products even if no reviews)
SELECT p.name, r.rating
FROM products p
LEFT JOIN reviews r ON p.product_id = r.product_id;

--11. RIGHT JOIN (Rarely used)
SELECT r.review_id, p.name
FROM products p
RIGHT JOIN reviews r ON p.product_id = r.product_id;

--12. MULTI-JOIN
SELECT o.order_id, u.full_name, p.name, oi.quantity
FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id
JOIN users u ON o.user_id = u.user_id
JOIN products p ON oi.product_id = p.product_id;

--13. Count total users
SELECT COUNT(*) AS total_users FROM users;

--14. Average product price
SELECT AVG(price) AS avg_price FROM products;

--15. Sales per user
SELECT u.full_name, SUM(o.total_amount) AS total_spent
FROM orders o
JOIN users u ON o.user_id = u.user_id
GROUP BY u.full_name;

--16. Count orders per status
SELECT status, COUNT(*) AS total
FROM orders
GROUP BY status;

--17. Maximum priced product per category
SELECT c.category_name, MAX(p.price) AS max_price
FROM products p
JOIN categories c ON p.category_id = c.category_id
GROUP BY c.category_name;

--18. Products above average price
SELECT * FROM products
WHERE price > (SELECT AVG(price) FROM products);

--19. Users who placed orders
SELECT full_name 
FROM users 
WHERE user_id IN (SELECT user_id FROM orders);

--20. Most expensive product
SELECT * FROM products 
WHERE price = (SELECT MAX(price) FROM products);

--21. Ranking products by price
SELECT name, price,
       RANK() OVER (ORDER BY price DESC) AS price_rank
FROM products;

--22. Running total of order amounts
SELECT order_id, total_amount,
       SUM(total_amount) OVER (ORDER BY order_id) AS running_total
FROM orders;

--23. Partition by category (top product in each category)
SELECT name, category_id, price,
       ROW_NUMBER() OVER (PARTITION BY category_id ORDER BY price DESC) AS rn
FROM products;

--24. Total quantity sold per product
SELECT p.name, SUM(oi.quantity) AS total_sold
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.name
ORDER BY total_sold DESC;

--25. Total sales by category
SELECT c.category_name, SUM(oi.price * oi.quantity) AS total_sales
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN categories c ON p.category_id = c.category_id
GROUP BY c.category_name
ORDER BY total_sales DESC;

--26. Users with no orders
SELECT * FROM users
WHERE user_id NOT IN (SELECT user_id FROM orders);

--27. Procedure: Get user's order history
DELIMITER $$  
CREATE PROCEDURE GetUserOrders(IN uid INT)
BEGIN
    SELECT o.order_id, o.total_amount, o.status
    FROM orders o
    WHERE o.user_id = uid;
END$$
DELIMITER ;

--28. View: Product sales summary
CREATE VIEW product_sales AS
SELECT p.product_id, p.name,
       SUM(oi.quantity) AS total_sold,
       SUM(oi.price * oi.quantity) AS revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_id, p.name;

--29. Trigger: Reduce inventory after order item insert
DELIMITER $$
CREATE TRIGGER reduce_stock
AFTER INSERT ON order_items
FOR EACH ROW
BEGIN
    UPDATE inventory
    SET stock = stock - NEW.quantity
    WHERE product_id = NEW.product_id;
END$$
DELIMITER ;

--30. Monthly sales
SELECT DATE_FORMAT(order_date, '%Y-%m') AS month,
       SUM(total_amount) AS monthly_sales
FROM orders
GROUP BY month
ORDER BY month;

--31. Best-selling category
SELECT c.category_name,
       SUM(oi.quantity) AS total_sold
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN categories c ON p.category_id = c.category_id
GROUP BY c.category_name
ORDER BY total_sold DESC
LIMIT 1;

--32. Customer lifetime value
SELECT u.full_name,
       SUM(o.total_amount) AS lifetime_value
FROM users u
JOIN orders o ON u.user_id = o.user_id
GROUP BY u.full_name
ORDER BY lifetime_value DESC;
