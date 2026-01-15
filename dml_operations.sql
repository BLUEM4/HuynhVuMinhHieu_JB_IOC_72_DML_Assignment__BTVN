-- 1. Insert dữ liệu
-- Thêm 10 khách hàng với đầy đủ thông tin
insert into customers (full_name, email, phone, city, join_date)
values
('Nguyen Van A', 'a@example.com', '0123456789', 'Ho Chi Minh', '2024-01-01'),
('Tran Thi B', 'b@example.com', '0987654321', 'Ha Noi', '2024-02-15'),
('Le Van C', 'c@example.com', NULL, 'Da Nang', '2024-03-10'),
('Pham Thi D', 'd@example.com', '0112233445', 'Ho Chi Minh', '2024-04-20'),
('Hoang Van E', 'e@example.com', '0556677889', 'Can Tho', '2024-05-05'),
('Vo Thi F', 'f@example.com', NULL, 'Ha Noi', '2024-06-12'),
('Dang Van G', 'g@example.com', '0334455667', 'Da Nang', '2024-07-18'),
('Bui Thi H', 'h@example.com', '0778899001', 'Ho Chi Minh', '2024-08-25'),
('Ngo Van I', 'i@example.com', NULL, 'Hue', '2024-09-30'),
('Do Thi J', 'j@example.com', '0990011223', 'Ho Chi Minh', '2024-10-11');

-- Thêm 15 sản phẩm thuộc ít nhất 3 danh mục khác nhau
insert into products (product_name, category, price, stock_quantity) 
values
('Laptop Dell', 'Electronics', 1000.00, 10),
('Smartphone Samsung', 'Electronics', 500.00, 20),
('TV Sony', 'Electronics', 800.00, 5),
('Headphones', 'Electronics', 100.00, 0),  -- stock=0
('T-shirt Cotton', 'Clothing', 20.00, 50),
('Jeans Pants', 'Clothing', 30.00, 40),
('Jacket Leather', 'Clothing', 50.00, 0),  -- stock=0
('Sneakers Nike', 'Clothing', 60.00, 30),
('Book: SQL Basics', 'Books', 10.00, 100),
('Book: Python Programming', 'Books', 15.00, 80),
('Book: Data Science', 'Books', 20.00, 0),  -- stock=0
('Mouse Wireless', 'Electronics', 25.00, 15),
('Keyboard Mechanical', 'Electronics', 40.00, 10),
('Dress Summer', 'Clothing', 25.00, 25),
('Book: Machine Learning', 'Books', 25.00, 50);
-- Thêm 8 đơn hàng với các trạng thái khác nhau
-- đơn hàng 1: customer 1, status pending
insert into orders (customer_id, order_date, total_amount, status) values (1, '2024-02-01', 1500.00, 'pending');
insert into order_detail (order_id, product_id, quantity, subunit_price) values (1, 1, 1, 1000.00), (1, 2, 1, 500.00);  
-- đơn hàng 2: customer 2, status confirmed
insert into orders (customer_id, order_date, total_amount, status) values (2, '2024-03-05', 820.00, 'confirmed');
insert into order_detail (order_id, product_id, quantity, subunit_price) values (2, 3, 1, 800.00), (2, 5, 1, 20.00);

-- đơn hàng 3: customer 3, status shipped
insert into orders (customer_id, order_date, total_amount, status) values (3, '2024-04-10', 100.00, 'shipped');
insert into order_detail (order_id, product_id, quantity, subunit_price) values (3, 4, 1, 100.00);  
-- đơn hàng 4: customer 4, status delivered
insert into orders (customer_id, order_date, total_amount, status) values (4, '2024-05-15', 50.00, 'delivered');
insert into order_detail (order_id, product_id, quantity, subunit_price) values (4, 7, 1, 50.00);

-- đơn hàng 5: customer 5, status pending
insert into orders (customer_id, order_date, total_amount, status) values (5, '2024-06-20', 35.00, 'pending');
insert into order_detail (order_id, product_id, quantity, subunit_price) values (5, 9, 1, 10.00), (5, 10, 1, 15.00), (5, 11, 1, 10.00);

-- đơn hàng 6: customer 6, status cancelled
insert into orders (customer_id, order_date, total_amount, status) values (6, '2024-07-25', 60.00, 'cancelled');
insert into order_detail (order_id, product_id, quantity, subunit_price) values (6, 8, 1, 60.00);

-- đơn hàng 7: customer 7, status confirmed
insert into orders (customer_id, order_date, total_amount, status) values (7, '2024-08-30', 65.00, 'confirmed');
insert into order_detail (order_id, product_id, quantity, subunit_price) values (7, 12, 1, 25.00), (7, 13, 1, 40.00);

-- đơn hàng 8: customer 8, status shipped
insert into orders (customer_id, order_date, total_amount, status) values (8, '2024-09-05', 25.00, 'shipped');
insert into order_detail (order_id, product_id, quantity, subunit_price) values (8, 14, 1, 25.00);

-- 2. update dữ liệu
-- cập nhật giá sản phẩm thuộc category 'electronics' tăng 10%
update products set price = price * 1.10 where category = 'electronics';

-- cập nhật số điện thoại cho khách hàng có email cụ thể (ví dụ: 'a@example.com')
update customers set phone = '0999999999' where email = 'a@example.com';

-- cập nhật trạng thái đơn hàng từ 'pending' sang 'confirmed' (cho tất cả hoặc cụ thể, ở đây tất cả)
update orders set status = 'confirmed' where status = 'pending';

-- 3. delete dữ liệu
-- xóa các sản phẩm có số lượng tồn kho = 0
delete from products where stock_quantity = 0;

-- xóa khách hàng không có đơn hàng nào
delete from customers where not exists (select 1 from orders where orders.customer_id = customers.customer_id);