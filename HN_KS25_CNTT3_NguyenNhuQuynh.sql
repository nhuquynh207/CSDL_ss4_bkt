create database ShopManager;
use ShopManager;

create table Categories (
	category_id int auto_increment primary key,
    category_name varchar(100) unique
);

create table Products (
	product_id int auto_increment primary key,
    product_name varchar(100) not null unique,
    price decimal(10,2) not null check(price>0),
    stock int default 1,
    category_id int not null,
    foreign key (category_id) REFERENCES Categories(category_id)
);

insert into Categories (category_name)
value ('Điện tử'),('Thời trang');

insert into Products(product_name , price ,stock ,category_id)
value 
	('iPhone 15', 25000000 , 10 ,1),
	('Samsung S23' , 20000000,  5, 1),
	('Áo sơ mi nam' , 500000 , 50 ,2),
	('Giày thể thao' , 1200000 , 20,2);

SET SQL_SAFE_UPDATES = 0;
update Products
set price = 26000000
where product_name = 'iPhone 15';

update Products
set stock = stock+ 10
where category_id = 1;

delete from Products
where product_id = 4;

delete from Products
where price<1000000;

select * from Products;

select * from Products where stock > 15;

select * from Products where price between 1000000 and 25000000;

select * from Products where product_name <> 'iPhone 15' and stock > 0;

select  * from Products where Category_id <> 1 and price > 500000;






