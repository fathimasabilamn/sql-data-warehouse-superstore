create database superstore_dw;
use superstore_dw;

-- creating bronze layer---
drop table if exists  bronze_superstore;
create table bronze_superstore
(row_id INT,
order_id VARCHAR(50),
order_date VARCHAR(50),
ship_date VARCHAR(50),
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
profit DECIMAL(5,2));







