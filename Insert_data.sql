USE ecommerce_db;

-- USERS
INSERT INTO users (full_name, email, phone, password_hash)
VALUES
('Aarav Sharma', 'aarav@example.com', '9876543210', 'hash1'),
('Priya Reddy', 'priya@example.com', '9876501234', 'hash2'),
('Rahul Mehta', 'rahul@example.com', '9876512345', 'hash3'),
('Sneha Patel', 'sneha@example.com', '9876523456', 'hash4'),
('Vikas Rao', 'vikas@example.com', '9876534567', 'hash5');

-- ADDRESSES
INSERT INTO addresses (user_id, address_line1, city, state, postal_code, country)
VALUES
(1, '12 MG Road', 'Bangalore', 'Karnataka', '560001', 'India'),
(2, '44 Jubilee Hills', 'Hyderabad', 'Telangana', '500033', 'India'),
(3, '88 Powai Lake', 'Mumbai', 'Maharashtra', '400076', 'India'),
(4, '21 SG Highway', 'Ahmedabad', 'Gujarat', '380015', 'India'),
(5, '17 Anna Nagar', 'Chennai', 'Tamil Nadu', '600040', 'India');

-- CATEGORIES
INSERT INTO categories (category_name)
VALUES
('Electronics'),
('Fashion'),
('Home Appliances'),
('Books'),
('Sports');

-- PRODUCTS
INSERT INTO products (name, description, price, category_id)
VALUES
('Smartphone A10', '6.5 inch display, 64GB storage', 14999, 1),
('Laptop Pro 14', '14 inch, 16GB RAM, SSD', 59999, 1),
('Men T-Shirt', 'Cotton round-neck', 499, 2),
('Air Fryer 3L', 'Healthy cooking without oil', 3499, 3),
('Cricket Bat', 'English willow professional', 1999, 5),
('Bluetooth Earbuds', 'Noise cancellation, 30hr battery', 1299, 1),
('Refrigerator 280L', 'Double door, frost free', 19999, 3),
('Running Shoes', 'Lightweight, breathable', 2499, 5),
('Python Programming Book', 'Beginner to Advance', 599, 4),
('Women Kurti', 'Designer embroidered', 899, 2);

-- INVENTORY
INSERT INTO inventory (product_id, stock)
VALUES
(1, 50),
(2, 20),
(3, 200),
(4, 30),
(5, 40),
(6, 100),
(7, 15),
(8, 60),
(9, 70),
(10, 120);

-- ORDERS
INSERT INTO orders (user_id, status, total_amount, shipping_address_id)
VALUES
(1, 'Delivered', 15998, 1),
(2, 'Shipped', 3499, 2),
(3, 'Pending', 499 + 1299, 3),
(4, 'Delivered', 2499 + 1999, 4),
(5, 'Cancelled', 59999, 5);

-- ORDER ITEMS
INSERT INTO order_items (order_id, product_id, quantity, price)
VALUES
(1, 1, 1, 14999),
(1, 6, 1, 1299),
(2, 4, 1, 3499),
(3, 3, 1, 499),
(3, 6, 1, 1299),
(4, 8, 1, 2499),
(4, 5, 1, 1999),
(5, 2, 1, 59999);

-- PAYMENTS
INSERT INTO payments (order_id, amount, method, payment_status)
VALUES
(1, 15998, 'UPI', 'Success'),
(2, 3499, 'Credit Card', 'Success'),
(3, 1798, 'UPI', 'Pending'),
(4, 4498, 'Debit Card', 'Success'),
(5, 59999, 'Credit Card', 'Refunded');

-- SHIPPING
INSERT INTO shipping (order_id, shipped_date, delivery_date, courier, tracking_number, shipping_status)
VALUES
(1, '2025-01-12', '2025-01-15', 'BlueDart', 'BD12345', 'Delivered'),
(2, '2025-01-10', NULL, 'DTDC', 'DT55544', 'In Transit'),
(3, NULL, NULL, NULL, NULL, 'Not Shipped'),
(4, '2025-01-08', '2025-01-10', 'EcomExpress', 'EC33221', 'Delivered'),
(5, NULL, NULL, NULL, NULL, 'Cancelled');

-- REVIEWS
INSERT INTO reviews (user_id, product_id, rating, review_text)
VALUES
(1, 1, 5, 'Excellent mobile for the price!'),
(2, 4, 4, 'Very useful kitchen product.'),
(3, 3, 4, 'Good quality T-shirt'),
(4, 8, 5, 'Perfect for running!'),
(5, 2, 3, 'Laptop is good but delivery was cancelled.');