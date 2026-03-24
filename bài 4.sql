-- tạo bảng product
create table product(
                        id serial primary key ,
                        name varchar(100),
                        category varchar(50),
                        pcice decimal(15,2),
                        stock int,
    manufacturer varchar(50)
);
insert into product
values (1,'Laptop Dell XPS 13','Laptop',25000000,12,'Dell'),
       (2,'Chuột Logitech M90','Phụ kiện',150000,50,'Logitech'),
       (3,'Bàn phím cơ Razer','Phụ kiện',2200000,0,'Razer'),
       (4,'Macbook Air M2','Laptop',32000000,7,'Apple'),
       (5,'iPhone 14 Pro Max','Điện thoại',35000000,15,'Apple'),
       (6,'Laptop Dell XPS 13','Laptop',25000000,12,'Dell'),
       (7,'Tai nghe AirPods 3','Phụ kiện',4500000,null,'Apple');
--1 Chèn dữ liệu mới: Thêm sản phẩm “Chuột không dây Logitech M170”, loại Phụ kiện, giá 300000, tồn kho 20, hãng Logitech
insert into product
values (8,'Chuột không dây Logitech M170','Phụ kiện',300000,20,'Logitech');
--2 Cập nhật dữ liệu: Tăng giá tất cả sản phẩm của Apple thêm 10%
update product p
set pcice = pcice * 1.1
where p.manufacturer='Apple';
--3 Xóa dữ liệu: Xóa sản phẩm có stock = 0
delete
from product p
where stock=0;
--4 Lọc theo điều kiện: Hiển thị sản phẩm có price BETWEEN 1000000 AND 30000000
select distinct id,name,pcice
from product p
where pcice between 1000000 and 30000000;
--5 Lọc giá trị NULL: Hiển thị sản phẩm có stock IS NULL
SELECT name,stock
FROM product
WHERE stock IS NULL;
--6 Loại bỏ trùng: Liệt kê danh sách hãng sản xuất duy nhất
select distinct category
from product
order by category;
--7 Sắp xếp dữ liệu Hiển thị toàn bộ sản phẩm, sắp xếp giảm dần theo giá, sau đó tăng dần theo tên
select id, name, category, pcice, stock, manufacturer
from product p
order by p.pcice desc ,p.name asc ;
--8 Tìm kiếm (LIKE và ILIKE): Tìm sản phẩm có tên chứa từ “laptop” (không phân biệt hoa thường)
select id,name, category
from product p
where p.name ilike '%laptop%';
--9 Giới hạn kết quả: Lấy về 2 sản phẩm đầu tiên sau khi sắp xếp theo giá giảm dần .
select id, name, category, pcice, stock, manufacturer
from product p
order by p.pcice desc
limit 2;