-- check for null or duplicates in primary key
-- excepation : no result

SELECT * FROM bronze_superstore;

SELECT ROW_ID,COUNT(*)
FROM bronze_superstore
group by row_id
HAVING count(*) >1 or row_id is null; -- no result

select distinct ship_mode
from bronze_superstore; 

-- checking unwanted spaces
-- expectation : no result
select order_id 
from bronze_superstore
where order_id!= trim(order_id); -- no result


select order_date
from bronze_superstore
where order_date != trim(order_date);

-- converting str to date 
select str_to_date(trim(order_date),'%m/%d/%Y')
from bronze_superstore;

select ship_mode
from bronze_superstore
where ship_mode != trim(ship_mode); -- no result

select customer_id
from bronze_superstore
where customer_id != trim(customer_id) 
or customer_id is null; -- no result

select distinct customer_name from bronze_superstore;
select customer_name
from bronze_superstore
where customer_name != trim(customer_name) 
or customer_name is null;

select distinct segment from bronze_superstore;
select segment
from bronze_superstore
where segment != trim(segment) 
or segment is null;

select distinct country from bronze_superstore;
select country
from bronze_superstore
where country != trim(country) 
or country is null;


select distinct country,region,product_id,category from bronze_superstore;
select country,state,postal_code
from bronze_superstore
where city  != trim(city) 
or state != trim(state)
or postal_code!= trim(postal_code);

select product_id from bronze_superstore
where product_id != trim(product_id);

select sales,quantity from 
bronze_superstore
where sales is null or sales < 0
or quantity is null or quantity < 0;

select profit from 
bronze_superstore
where profit is null or profit < 0;


select quantity from 
bronze_superstore
where quantity is null or sales < 0;

select * from silver_superstore;

------------------------------------------
-- checking silver_customers primary key--
------------------------------------------

select customer_id,count(*)
from silver_customers
group by customer_id
having count(*)>1;

-- after cleaning checking ---
select count(customer_id)
from silver_orders;
select count(distinct customer_id) from silver_superstore; 

----------------------------------------------
-- checking silver_orders primary_key ----
----------------------------------------------

select order_id, count(*)
from silver_orders
group by order_id
having count(*)>1;

--- after cleaning checking ---
select count(order_id)
from silver_orders;

select count(distinct order_id) 
from silver_superstore;

----------------------------------------------
-- checking silver_products primary_key ----
----------------------------------------------
select count(product_id)
from silver_products;

-- checking after cleaning ----
select count(product_id)
from silver_superstore;

select count(distinct product_id)
from silver_products;
