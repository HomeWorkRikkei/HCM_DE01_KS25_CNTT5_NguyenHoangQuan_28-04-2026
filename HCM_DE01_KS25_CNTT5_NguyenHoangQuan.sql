create database salesManagement;
use salesManagement;

create table products(
	id varchar(10) primary key,
    name varchar(255) not null unique,
    brand varchar(255) not null,
    price decimal(18,2) check(price>0),
    stock int check(stock>0)
);

create table customers(
	id varchar(10) primary key,
    name varchar(255) not null,
    email varchar(255) not null unique,
    phoneNumber varchar(11) not null unique,
    address varchar(255) not null
);

create table orders(
	id varchar(10) primary key,
    customerid varchar(10),foreign key (customerid) references customers(id),
    orderdate timestamp default current_timestamp,
    totalprice decimal(18,2) check(totalprice>0)
);

create table order_detail(
	id varchar(10) primary key,
    orderid varchar(10), foreign key (orderid) references orders(id),
    productid varchar(10), foreign key (productid) references products(id),
    quantity int check(quantity>0),
    currentprice decimal(18,2) check(currentprice>0)
);

alter table orders
add note text;

alter table products
rename column brand to manufacturer;

drop table orders;
drop table order_detail;

-- SET SQL_SAFE_UPDATES = 1;
-- delete from products;

INSERT INTO products VALUES 
('P01','iPhone 15','Apple',12000000,10), 
('P02','S24 Ultra','Samsung',13000000,15), 
('P03','MacBook M3','Apple',12500000,5), 
('P04','Sony WH-1000XM5','Sony',400000,20), 
('P05','Dell XPS 13','Dell',15000000,8);

INSERT INTO customers VALUES 
('C01','An','an@gmail.com','0901234567','HCMC'), 
('C02','Binh','binh@gmail.com','0902345678','Hanoi'), 
('C03','Chi','chi@gmail.com','0903456789','Da Nang'), 
('C04','Dung','dung@gmail.com','0904567890','Can Tho'), 
('C05','Hoa','hoa@gmail.com','0905678901','Hue');

INSERT INTO orders VALUES 
('DH001','C01',now(),12000000,''), 
('DH002','C02',now(),25500000,''), 
('DH003','C03',now(),800000,''), 
('DH004','C04',now(),300000,''), 
('DH005','C05',now(),15000000,'');

INSERT INTO order_detail VALUES 
('D01','DH001','P01',1,12000000), 
('D02','DH002','P02',1,13000000), 
('D03','DH002','P03',1,12500000), 
('D04','DH003','P04',2,400000), 
('D05','DH005','P05',1,15000000);

SET SQL_SAFE_UPDATES = 0;
update products
set price = price*1.1
where manufacturer='Apple';
SET SQL_SAFE_UPDATES = 1;

delete from customers
where phonenumber is null;

select * from orders
where totalprice >10000000 and totalprice<20000000;

select * from orders
where id = 'DH001';

SELECT id, orderdate 
FROM orders 
WHERE customerid IN (SELECT id FROM customers WHERE address = 'HCMC');