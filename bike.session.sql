select * FROM interactions

select * from products

select 
-- sub_category ,
category as productcatehory,
count(stock_quantity) as qty
from products
GROUP BY productcatehory
ORDER BY qty desc LIMIT 5

select 
brand,
sub_category as subcategory,
sum(price) as prices
from products
group by brand,subcategory
order by prices desc limit 10


select 
brand,
-- sub_category as subcategory,
sum(price) as prices
from products
group by brand
order by prices asc limit 5

select sub_category ,
sum(price) as prices
from products 
group by sub_category
order by  prices desc limit 10

with (
    select 
    sum(price)as prices
    from products
) as pricing
select * from pricing