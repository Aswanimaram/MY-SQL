create database market;

use market;
drop table if exists market_items;

create table market_items ( 
		ID int auto_increment primary key, 
        item_name char(50),
        price float,
        discount float
        );

select * from market_items;
 
 -- inserting some dummy records
 insert into market_items(item_name, price, discount)
 values('Pen', 50.45, -2.49),
 ('Ball', 85.99, 8.3215),
 ('Notebook', 49.656, 6.4567),
 ('Pencil', 5.001, -0.001),
 ('Bottle', 99.999, -6.02235),
 ('Drawingbook', 125.652, 0);
 
 -- find all records actual price
 SELECT ID,item_name,(price - (price * Discount / 100)) AS actual_price FROM market_items;

 
 -- return all records price, value with 2 decimal places
 SELECT ID,item_name,ROUND(price, 2) AS price,ROUND(discount, 2) AS discount,ROUND(price - (price * discount / 100), 2) AS actual_price FROM market_items;
        
		
