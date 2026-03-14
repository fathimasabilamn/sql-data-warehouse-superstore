--- creating silver layer---
DROP table silver_superstore;
create table silver_superstore
(row_id INT,
order_id VARCHAR(50),
order_date DATE,
ship_date DATE,
ship_mode VARCHAR(50),
customer_id VARCHAR(50),
customer_name VARCHAR (50),
segment VARCHAR (50),
country VARCHAR(50),
city VARCHAR(50),
state VARCHAR(50),
postal_code VARCHAR(20),
region VARCHAR(20),
product_id VARCHAR(50),
category VARCHAR(50),
sub_category VARCHAR (50),
product_name VARCHAR(50),
sales DECIMAL(10,2),
quantity INT,
discount DECIMAL(5,2),
profit DECIMAL(5,2),
dwh_create_date DATETIME DEFAULT NOW());

-- inserting intp silver_superstone

insert into silver_superstore
(row_id,
order_id ,
order_date,
ship_date,
ship_mode,
customer_id,
customer_name,
segment,
country,
city,
state,
postal_code,
region ,
product_id,
category ,
sub_category,
product_name,
sales,
quantity,
discount,
profit)
select
row_id,
order_id,
str_to_date(trim(order_date),'%m/%d/%Y') order_date, -- cast(order_date as date)order_date, -- changing to date format
str_to_date(trim(ship_date),'%m/%d/%Y')  ship_date,  -- changing to date format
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


--------------------------------
-- splitting the silver tables
--------------------------------

---- silver_customers ------
drop table silver_customers;
create table silver_customers (
customer_id varchar(50),
customer_name varchar(50),
segment varchar(50));

insert into silver_customers(
customer_id,
customer_name,
segment)
select distinct customer_id,
customer_name,
segment
from silver_superstore;

---- silver_orders-------
drop table if exists silver_orders;
create table silver_orders (
order_id VARCHAR(50),
order_date DATE,
ship_date DATE,
ship_mode VARCHAR(50),
city VARCHAR(50),
state VARCHAR(50),
country VARCHAR(50),
region VARCHAR(20),
postal_code VARCHAR(20));

insert into silver_orders(
order_id,
order_date, 
ship_date,
ship_mode,
city,
state,
country,
region,
postal_code) 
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

---- silver_products ------
drop table if exists silver_products; 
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

---- silver_sales ------
drop table if exists silver_sales;
create table silver_sales(
row_id int,
order_id varchar(50),
product_key int,
product_name varchar(50),
customer_id varchar(50),
sales decimal (10,2),
quantity int,
discount decimal(5,2),
profit decimal(5,2));

truncate table silver_sales;
 insert into silver_sales(
row_id,
order_id,
product_key,
product_name,
customer_id,
sales,
quantity,
discount,
profit)
select
s.row_id,
s.order_id,
p.product_key,
p.product_name,
s.customer_id,
s.sales,
s.quantity,
s.discount,
s.profit
from silver_superstore s
left join silver_products p
on s.product_id = p.product_id
and s.product_name = p.product_name;


select * from silver_customers;
select * from silver_orders;
select count(*) from silver_superstore;
select* from silver_products;
select count(*)from silver_customers;
