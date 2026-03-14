-------------------------------
-- creating golden layer---
-------------------------------

---- gold_dim_customers -----
drop table if exists gold_dim_customers;
create table gold_dim_customers as 
select customer_id,
	customer_name,
	segment
from silver_customers;


--- gold_dim_orders -----
drop table if exists gold_dim_orders;
create table gold_dim_orders as
select 
	 order_id,
	order_date, 
	ship_date,
	ship_mode,
    city,
	state,
	country,
	region,
	postal_code
from silver_orders;

--- gold_dim_products ----
drop table if exists gold_dim_products;
create table gold_dim_products as
	select
	product_key,
	product_id,
	category,
	sub_category,
	product_name 
    from silver_products;

--- gold_fact_sales ----
drop table if exists gold_fact_sales;
create table gold_fact_sales as
	select
	row_id,
	order_id,
	product_key,
	product_name,
	customer_id,
	sales,
	quantity,
	discount,
	profit from silver_sales;