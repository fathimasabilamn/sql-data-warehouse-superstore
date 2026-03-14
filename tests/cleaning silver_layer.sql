select
row_id,
order_id,
str_to_date(trim(order_date),'%m/%d/%Y') order_date, -- cast(order_date as date)order_date, -- changing to date format
str_to_date(trim(ship_date),'%m/%d/%Y')  ship_date, -- cast(ship_date as date) ship_date,  -- changing to date format
ship_mode,
customer_id,
customer_name,
segment,
country,
city,
state,
postal_code,
region,
product_id,
category,
sub_category,
product_name,
sales,
quantity,
discount,
profit
from bronze_superstore;


---------------------------------------
-- cleaning the silver_customers table
---------------------------------------
select distinct customer_id,
customer_name,
segment
from silver_superstore;

---------------------------------------
-- cleaning the silver_orders table
---------------------------------------
select 
distinct order_id,
order_date, 
ship_date,
ship_mode,
city,
state,
country,
region,
postal_code
from silver_superstore;


---------------------------------------
-- cleaning the silver_product table
---------------------------------------
create table silver_products as
	select
	distinct product_id,
	category,
	sub_category,
	product_name
	from silver_superstore;
    
 select count(*) from silver_products; 
 select count(distinct product_id) from silver_superstore; 
 -- here both are different because in silver_product table product_id is not unique 
 
 select
 product_id,
 category,
 sub_category,
 product_name
from silver_products
group by product_id,
 category,
 sub_category,
 product_name
 order by 1,3,4;
 
 select
 product_id,
 category,
 sub_category,
 product_name
from silver_products 
 where product_id = 'FUR-BO-10002213'; 
 -- here we can see the product_id is same but name is different so cannot make product_id as primary key
 
 -- we have to create a new column as primary key
 
drop table silver_products;
create table silver_products(
product_key int NOT NULL auto_increment , 
product_id varchar(50),
category varchar(50),
sub_category varchar(50),
product_name varchar(50),
primary key(PRODUCT_KEY));

INSERT into silver_products(
product_id,
category,
sub_category,
product_name)
select
distinct product_id,
category,
sub_category,
product_name
from silver_superstore;

select * 
from silver_products
where product_id = 'FUR-BO-10002213';  -- we get the product_name as two different row with primary key as product_key no duplicates

  