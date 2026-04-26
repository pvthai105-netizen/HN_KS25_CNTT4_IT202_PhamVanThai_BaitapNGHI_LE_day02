create database management_customer_d02;
use  management_customer_d02;

create table customers (
	customer_id int primary key auto_increment,
    full_name varchar(100) not null,
    email varchar(50) not null unique,
    dob date not null,
    gender varchar(10) not null,
    phone varchar(15) not null,
	address varchar(255) 
);
create table categories(
	category_id int primary key auto_increment,
    category_name varchar(100) not null
);

create table products (
	product_id int primary key auto_increment,
    product_name varchar(100) not null,
    price decimal(15, 2) not null,
    category_id int not null,
	stock_quantity int default 0,
    foreign key (category_id) references categories(category_id)
);

create table orders(
	order_id int primary key auto_increment,
    customer_id int,
    order_date datetime default (current_date),
    status varchar(50) default 'Chờ xử lý',
	foreign key (customer_id) references customers(customer_id) 
);

create table order_details(
	order_detail_id int primary key auto_increment,
    order_id int,
    product_id int,
    quantity int check(quantity >= 0),
    price decimal (12, 2) check (price >= 0),
	foreign key (order_id) references orders(order_id), 
	foreign key (product_id) references products(product_id) 
);

insert into categories (category_name) 
values
('Nước giải khát'),
('Thực phẩm'),
('Đồ gia dụng'),
('Bánh kẹo');

insert into customers (full_name, phone, email, dob, gender, address) 
values
('Nguyễn Văn An',   '0901111111', 'an.nguyen@email.com',    '1990-05-10', 'Nam',  'Hà Nội'),
('Nguyễn Thị Bích', '0902222222', 'bich.nguyen@email.com',  '1995-08-22', 'Nữ',   'TP. Hồ Chí Minh'),
('Trần Văn Cường',  '0903333333', 'cuong.tran@email.com',   '1988-03-15', 'Nam',  'Hà Nội'),
('Lê Thị Dung',     '0904444444', 'dung.le@email.com',      '1993-11-30', 'Nữ',   'Đà Nẵng'),
('Phạm Minh Đức',   '0905555555', 'duc.pham@email.com',     '1997-07-07', 'Nam',  'Hải Phòng'),
('Nguyễn Hoàng Em', '0906666666', 'em.nguyen@email.com',    '2000-01-01', 'Nam',  'Cần Thơ'),
('Vũ Thị Phương',   '0907777777', 'phuong.vu@email.com',    '1992-09-18', 'Nữ',   'Hà Nội'),
('Hoàng Văn Giang', '0908888888', 'giang.hoang@email.com',  '1985-12-25', 'Nam',  'Nghệ An'),  -- chưa mua
('Đỗ Thị Hoa',      '0909999999', 'hoa.do@email.com',       '1998-04-14', 'Nữ',   'Hà Nội'),   -- chưa mua
('Bùi Văn Inh',     '0910000000', 'inh.bui@email.com',      '1991-06-20', 'Nam',  'Thanh Hóa');-- chưa mua


insert into products (product_name, price, stock_quantity, category_id) 
values
('Nước ngọt Coca-Cola 330ml',  15000.00, 200, 1),
('Nước tăng lực Redbull',      25000.00, 150, 1),
('Trà xanh 0 độ 450ml',        12000.00,   0, 1), 
('Nước suối Lavie 500ml',       8000.00, 300, 1),  
('Pepsi 330ml',                14000.00, 180, 1),
('Nước cam ép 1L',             45000.00,  80, 1),
('Sting dâu 330ml',            18000.00,  90, 1),
('Bánh mì sandwich',           20000.00, 100, 2),
('Mì gói Hảo Hảo',             5000.00, 500, 2),
('Nồi cơm điện mini',         350000.00,  30, 3),
('Kẹo dừa Bến Tre 200g',       35000.00, 120, 4),
('Nước ép dưa hấu 500ml',      55000.00,  60, 1);  


insert into orders (customer_id, order_date, status) 
values
(1, '2025-04-10', 'Đã giao'),
(2, '2025-04-15', 'Đã giao'),
(3, '2025-05-01', 'Đang giao'),
(1, '2025-05-20', 'Đã giao'),
(4, '2025-06-02', 'Đã hủy'),
(5, '2025-06-10', 'Chờ xử lý'),
(6, '2025-06-18', 'Đang giao'),
(7, '2025-07-01', 'Chờ xử lý');


insert into order_details (order_id, product_id, quantity, price) 
values
(1, 1,  3, 15000.00), 
(1, 2,  2, 25000.00), 
(2, 5,  5, 14000.00), 
(2, 6,  1, 45000.00),
(3, 7,  4, 18000.00),
(3, 8,  2, 20000.00),  
(4, 1,  6, 15000.00),
(4, 11, 3, 35000.00),  
(5, 9, 10,  5000.00), 
(6, 10, 1, 350000.00), 
(7, 2,  3, 25000.00),  
(8, 5,  2, 14000.00);  

select * from categories;
select * from customers;
select * from products;
select * from orders;
select * from order_details;

-- yêu cầu công việc 
-- 1 
select * 
from products 
where (price between 10000 and 50000 ) 
and (stock_quantity > 0 ) 
and category_id = 
(select category_id from categories where category_name = 'Nước giải khát');

-- 2 
select *
from customers
where full_name like 'Nguyễn%' or address = 'Hà Nội';

-- 3
select o.order_id, o.order_date, o.status, c.full_name
from orders o 
join customers c on o.customer_id = c.customer_id
order by order_date desc;

-- 4
select c.full_name, o.order_date, p.product_name, od.quantity, od.price
from customers c 
join orders o on c.customer_id = o.customer_id
join  order_details od on o.order_id =  od.order_id
join products p on od.product_id = p.product_id;

-- 5
select * 
from customers c
where not exists 
(select 1 
from orders o 
where o.customer_id = c.customer_id);