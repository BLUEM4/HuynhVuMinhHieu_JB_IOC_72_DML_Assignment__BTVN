-- phần 2: truy vấn dữ liệu
-- 1. tìm khách hàng theo tên (sử dụng ilike, ví dụ tìm chứa 'van')
select * from customers where full_name ilike '%van%';

-- 2. lọc sản phẩm theo khoảng giá (sử dụng between, ví dụ 20-50)
select * from products where price between 20 and 50;

-- 3. tìm khách hàng chưa có số điện thoại (is null)
select * from customers where phone is null;

-- 4. top 5 sản phẩm có giá cao nhất (order by + limit)
select * from products order by price desc limit 5;

-- 5. phân trang danh sách đơn hàng (limit + offset, ví dụ trang 2, 3 đơn/trang: offset 3 limit 3)
select * from orders order by order_date desc limit 3 offset 3;

-- 6. đếm số khách hàng theo thành phố (distinct + count, nhưng dùng group by cho chính xác)
select city, count(customer_id) as so_khach_hang from customers group by city;

-- 7. tìm đơn hàng trong khoảng thời gian (between với date, ví dụ 2024-01-01 đến 2024-12-31)
select * from orders where order_date between '2024-01-01' and '2024-12-31';

-- 8. sản phẩm chưa được bán (not exists, sử dụng order_detail - đã đổi tên)
select * from products p where not exists (select 1 from order_detail od where od.product_id = p.product_id);