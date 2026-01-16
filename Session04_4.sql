create table products (
	id serial primary key,
	name varchar(100),
	category varchar(50),
	price int,
	stock int,
	manufacturer varchar(50)
);

insert into products (name, category, price, stock, manufacturer) values
('Laptop Dell XPS 13', 'Laptop', 25000000, 12, 'Dell'),
('Chuột Logitech M90', 'Phụ kiện', 150000, 50, 'Logitech'),
('Bàn phím cơ Razer', 'Phụ kiện', 2200000, 0, 'Razer'),
('Macbook Air M2', 'Laptop', 32000000, 7, 'Apple'),
('iPhone 14 Pro Max', 'Điện thoại', 35000000, 15, 'Apple'),
('Laptop Dell XPS 13', 'Laptop', 25000000, 12, 'Dell'),
('Tai nghe AirPods 3', 'Phụ kiện', 4500000, Null, 'Apple');

-- Thêm sản phẩm “Chuột không dây Logitech M170”, loại Phụ kiện, giá 300000, tồn kho 20, hãng Logitech
insert into products (name, category, price, stock, manufacturer) values
('Chuột không dây Logitech M170', 'Phụ kiện', 300000, 20, 'Logitech');

-- Tăng giá tất cả sản phẩm của Apple thêm 10%
update products set price = price * 1.10 where manufacturer = 'Apple';

-- Xóa sản phẩm có stock = 0
delete from products where stock = 0;

-- Hiển thị sản phẩm có price BETWEEN 1000000 AND 30000000
select name, price from products where price between 100000 and 30000000;

-- Hiển thị sản phẩm có stock IS NULL
select name, stock from products where stock is null;

-- Liệt kê danh sách hãng sản xuất duy nhất
select distinct manufacturer from products;

-- Hiển thị toàn bộ sản phẩm, sắp xếp giảm dần theo giá, sau đó tăng dần theo tên
select * from products
order by price desc, name asc;

-- Tìm sản phẩm có tên chứa từ “laptop” (không phân biệt hoa thường)
select name from products where name ilike '%laptop%';

-- Chỉ hiển thị 2 sản phẩm đầu tiên sau khi sắp xếp
select * from products order by name limit 2;