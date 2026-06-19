use  ecommerce_db
INSERT INTO customers (name, email, phone, password) VALUES
('Anjali Nair', 'anjali.nair@email.com', '9876543210', 'pass_hash_01'),
('Rahul Menon', 'rahul.menon@email.com', '9876543211', 'pass_hash_02'),
('Priya Suresh', 'priya.suresh@email.com', '9876543212', 'pass_hash_03'),
('Arjun Pillai', 'arjun.pillai@email.com', '9876543213', 'pass_hash_04'),
('Divya Krishnan', 'divya.krishnan@email.com', '9876543214', 'pass_hash_05'),
('Vishnu Raj', 'vishnu.raj@email.com', '9876543215', 'pass_hash_06'),
('Meera Thomas', 'meera.thomas@email.com', '9876543216', 'pass_hash_07'),
('Sanjay Kumar', 'sanjay.kumar@email.com', '9876543217', 'pass_hash_08'),
('Lakshmi Iyer', 'lakshmi.iyer@email.com', '9876543218', 'pass_hash_09'),
('Karthik Nambiar', 'karthik.nambiar@email.com', '9876543219', 'pass_hash_10');

INSERT INTO categories (category_name) VALUES
('Electronics'),
('Clothing'),
('Footwear'),
('Home Appliances'),
('Books'),
('Toys'),
('Beauty & Personal Care'),
('Sports & Fitness'),
('Furniture'),
('Groceries');

INSERT INTO suppliers (supplier_name, contact_number, email) VALUES
('TechWorld Pvt Ltd', '8012345001', 'contact@techworld.com'),
('FashionHub India', '8012345002', 'info@fashionhub.com'),
('StepRight Footwear', '8012345003', 'sales@stepright.com'),
('HomeEase Appliances', '8012345004', 'support@homeease.com'),
('PageTurner Books', '8012345005', 'orders@pageturner.com'),
('ToyVerse', '8012345006', 'hello@toyverse.com'),
('GlowUp Beauty', '8012345007', 'care@glowup.com'),
('ProSport Gear', '8012345008', 'info@prosport.com'),
('WoodCraft Furniture', '8012345009', 'sales@woodcraft.com'),
('FreshFarm Organics', '8012345010', 'orders@freshfarm.com');

INSERT INTO coupons (coupon_code, discount_percent, valid_from, valid_to) VALUES
('WELCOME10', 10.00, '2026-01-01', '2026-12-31'),
('FEST20', 20.00, '2026-10-01', '2026-11-30'),
('SUMMER15', 15.00, '2026-04-01', '2026-06-30'),
('NEWUSER5', 5.00, '2026-01-01', '2026-12-31'),
('FLAT50', 50.00, '2026-12-20', '2026-12-31'),
('FESTIVE25', 25.00, '2026-09-01', '2026-09-30'),
('MEGA30', 30.00, '2026-07-01', '2026-07-15'),
('CLEARANCE40', 40.00, '2026-08-01', '2026-08-10'),
('LOYAL10', 10.00, '2026-01-01', '2026-12-31'),
('FIRSTBUY15', 15.00, '2026-01-01', '2026-12-31');

INSERT INTO admin (name, email, role) VALUES
('Suresh Babu', 'suresh.admin@email.com', 'Super Admin'),
('Nisha Varma', 'nisha.admin@email.com', 'Inventory Manager'),
('Manoj Pillai', 'manoj.admin@email.com', 'Order Manager'),
('Anu Joseph', 'anu.admin@email.com', 'Customer Support'),
('Ravi Shankar', 'ravi.admin@email.com', 'Product Manager'),
('Deepa Mohan', 'deepa.admin@email.com', 'Finance Admin'),
('Vinod Kumar', 'vinod.admin@email.com', 'Marketing Admin'),
('Sona Thomas', 'sona.admin@email.com', 'Supplier Coordinator'),
('Hari Krishnan', 'hari.admin@email.com', 'Returns Manager'),
('Latha Menon', 'latha.admin@email.com', 'Catalog Manager');

INSERT INTO products (product_name, category_id, supplier_id, price, stock_quantity, description) VALUES
('Wireless Mouse', 1, 1, 599.00, 50, 'Ergonomic wireless mouse with USB receiver'),
('Cotton T-Shirt', 2, 2, 399.00, 100, '100% cotton round-neck t-shirt'),
('Running Shoes', 3, 3, 2499.00, 40, 'Lightweight breathable running shoes'),
('Microwave Oven', 4, 4, 6999.00, 20, '20L solo microwave oven'),
('Fiction Novel', 5, 5, 299.00, 80, 'Bestselling fiction paperback'),
('Remote Control Car', 6, 6, 1299.00, 35, 'Rechargeable RC car with LED lights'),
('Face Moisturizer', 7, 7, 499.00, 60, 'Daily hydrating face moisturizer 100ml'),
('Cricket Bat', 8, 8, 1599.00, 25, 'Kashmir willow cricket bat'),
('Wooden Chair', 9, 9, 3499.00, 15, 'Solid wood dining chair'),
('Organic Rice 5kg', 10, 10, 549.00, 90, 'Naturally grown organic rice, 5kg pack');

INSERT INTO cart (customer_id, product_id, quantity) VALUES
(1, 1, 2),
(2, 3, 1),
(3, 5, 3),
(4, 2, 1),
(5, 7, 2),
(6, 9, 1),
(7, 4, 1),
(8, 6, 2),
(9, 10, 4),
(10, 8, 1);

INSERT INTO wishlist (customer_id, product_id) VALUES
(1, 4),
(2, 6),
(3, 2),
(4, 9),
(5, 1),
(6, 3),
(7, 10),
(8, 5),
(9, 7),
(10, 8);

INSERT INTO orders (customer_id, address_id, coupon_id, total_amount, order_status) VALUES
(1, 1, 1, 1198.00, 'delivered'),
(2, 2, NULL, 2499.00, 'shipped'),
(3, 3, 2, 897.00, 'pending'),
(4, 4, NULL, 798.00, 'delivered'),
(5, 5, 3, 998.00, 'pending'),
(6, 6, NULL, 3499.00, 'shipped'),
(7, 7, 4, 6999.00, 'delivered'),
(8, 8, NULL, 2598.00, 'cancelled'),
(9, 9, 5, 2196.00, 'pending'),
(10, 10, NULL, 1599.00, 'shipped');

INSERT INTO order_items (order_id, product_id, quantity, price_at_purchase) VALUES
(1, 1, 2, 599.00),
(2, 3, 1, 2499.00),
(3, 5, 3, 299.00),
(4, 2, 2, 399.00),
(5, 7, 2, 499.00),
(6, 9, 1, 3499.00),
(7, 4, 1, 6999.00),
(8, 6, 2, 1299.00),
(9, 10, 4, 549.00),
(10, 8, 1, 1599.00);

INSERT INTO payments (order_id, payment_method, payment_status, amount) VALUES
(1, 'card', 'completed', 1198.00),
(2, 'upi', 'completed', 2499.00),
(3, 'cod', 'pending', 897.00),
(4, 'netbanking', 'completed', 798.00),
(5, 'card', 'pending', 998.00),
(6, 'upi', 'completed', 3499.00),
(7, 'card', 'completed', 6999.00),
(8, 'cod', 'failed', 2598.00),
(9, 'upi', 'pending', 2196.00),
(10, 'card', 'completed', 1599.00);

INSERT INTO shipping (order_id, courier_name, tracking_number, delivery_status, expected_delivery_date) VALUES
(1, 'BlueDart', 'BD123456789', 'delivered', '2026-06-10'),
(2, 'Delhivery', 'DL987654321', 'in_transit', '2026-06-20'),
(3, 'India Post', 'IP456789123', 'processing', '2026-06-25'),
(4, 'DTDC', 'DT789123456', 'delivered', '2026-06-12'),
(5, 'BlueDart', 'BD223456780', 'processing', '2026-06-22'),
(6, 'Delhivery', 'DL887654322', 'in_transit', '2026-06-19'),
(7, 'India Post', 'IP556789124', 'delivered', '2026-06-14'),
(8, 'DTDC', 'DT889123457', 'returned', '2026-06-18'),
(9, 'BlueDart', 'BD323456781', 'processing', '2026-06-26'),
(10, 'Delhivery', 'DL787654323', 'in_transit', '2026-06-21');

INSERT INTO reviews (product_id, customer_id, rating, comment) VALUES
(1, 1, 5, 'Excellent build quality and works smoothly.'),
(3, 2, 4, 'Comfortable shoes, good for daily running.'),
(5, 3, 5, 'Gripping story, finished it in two days.'),
(2, 4, 3, 'Fabric is okay but sizing runs a bit small.'),
(7, 5, 4, 'Lightweight and absorbs quickly into skin.'),
(9, 6, 5, 'Sturdy chair, looks great in the living room.'),
(4, 7, 2, 'Heats unevenly, expected better for the price.'),
(6, 8, 4, 'Kids loved it, controls are responsive.'),
(10, 9, 5, 'Good quality rice, will order again.'),
(8, 10, 4, 'Solid bat, good balance for beginners.');