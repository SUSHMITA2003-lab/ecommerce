use  ecommerce_db

-- Display the names and emails of all customers.

-- List all products that belong to the 'Electronics' category. 
SELECT p.product_name, p.price FROM products p JOIN categories c ON p.category_id = c.category_id WHERE c.category_name = 'Electronics';

-- Find all products with stock_quantity less than 50.
SELECT product_name, stock_quantity FROM products WHERE stock_quantity < 50;

-- Display all coupons that give more than 10% discount.
SELECT coupon_code, discount_percent FROM coupons WHERE discount_percent > 10;

-- List all suppliers along with their contact numbers.
SELECT supplier_name, contact_number FROM suppliers;

-- Find all orders placed with the 'card' payment method.
SELECT o.order_id, o.total_amount, p.payment_method FROM orders o JOIN payments p ON o.order_id = p.order_id WHERE p.payment_method = 'card';

-- Display the names of all admins along with their roles.
SELECT name, role FROM admin;

-- List all reviews with a rating of 5.
SELECT review_id, product_id, customer_id, comment FROM reviews WHERE rating = 5;

-- Find the cheapest product in the products table.
SELECT product_name, price FROM products ORDER BY price ASC LIMIT 1;

-- Display all addresses located in the city 'Kochi'.
SELECT * FROM addresses WHERE city = 'Kochi';

-- Display all columns and rows from the customers table.
SELECT * FROM customers;

-- List all category names from the categories table.
SELECT category_name FROM categories;

-- Find the product with the highest price.
SELECT product_name, price FROM products ORDER BY price DESC LIMIT 1;

-- Display all orders with order_status as 'delivered'.
SELECT * FROM orders WHERE order_status = 'delivered';

-- . List all customer names in alphabetical order.
SELECT name FROM customers ORDER BY name ASC;

-- Find all products priced exactly ₹599.
SELECT * FROM products WHERE price = 599;  

-- Display the total number of customers in the table.
SELECT COUNT(*) AS total_customers FROM customers;

-- List all payment records where payment_status is 'completed'.
SELECT * FROM payments WHERE payment_status = 'completed';

-- Find all shipping records with courier_name as 'BlueDart'.
SELECT * FROM shipping WHERE courier_name = 'BlueDart';

-- . Display all coupon codes that start with the letter 'F'.
SELECT coupon_code FROM coupons WHERE coupon_code LIKE 'F%';

-- INTERMEDIATE LEVEL

-- List all customers along with their email and phone number.
SELECT name, email, phone FROM customers;


-- Display all products priced above ₹1000.
select * from products where  price >1000;


-- Find the total number of products in each category.
SELECT c.category_name, COUNT(p.product_id)
FROM products p
JOIN categories c
ON p.category_id = c.category_id
GROUP BY c.category_name;


-- List all orders with the status 'pending'.
select * from orders where order_status = 'pending'


-- Find the most expensive product in the products table.
select * from products ORDER BY price DESC limit 1;


-- Display the total quantity sold for each product.
SELECT p.product_name, SUM(oi.quantity) AS total_sold
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_name;


-- find all customers who have added items to their whishlists
select  c.name from customers c JOIN wishlist w ON c.customer_id = w.customer_id;


-- List all orders along with their payment status and payment method.
select o.order_id, p.payment_method, p.payment_status FROM orders o JOIN payments p ON o.order_id=p.order_id;


-- Calculate the average rating for each product.
SELECT p.product_name, AVG(r.rating) AS avg_rating
FROM reviews r
JOIN products p ON r.product_id = p.product_id
GROUP BY p.product_name;


-- Find the number of orders placed by each customer.
select c.name ,COUNT(o.order_id) from customers c JOIN orders o ON c.customer_id=o.order_id group by c.name;


-- List the top 5 products with the highest stock_quantity remaining.
SELECT product_name, stock_quantity
FROM products
ORDER BY stock_quantity DESC
LIMIT 5;


-- Display all orders that used a coupon.
select * from  orders where coupon_id is not null;


--  Find the total revenue generated across all orders.
SELECT SUM(total_amount)  FROM orders;

-- ADVANCE LEVEL

-- Customers who never placed an order
select c.name from customers c join orders o ON c.customer_id=o.customer_id where o.order_id IS NULL;

-- Products never ordered
SELECT p.product_name
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id
WHERE oi.order_item_id IS NULL;

-- Customer who spent the most

SELECT c.name, SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.name
ORDER BY total_spent DESC
LIMIT 1;

-- Products with supplier and category name
SELECT p.product_name, s.supplier_name, c.category_name
FROM products p
JOIN suppliers s ON p.supplier_id = s.supplier_id
JOIN categories c ON p.category_id = c.category_id;

-- Average order value per customer

SELECT c.name, AVG(o.total_amount) 
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.name;

















