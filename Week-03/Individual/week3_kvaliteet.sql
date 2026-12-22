--=======================================
-- LEARN: N3 töövihik
--=======================================

--=======================================
-- ARVUDE TABEL
--=======================================
with sales_count as(
  select count (*) as total
  from sales
),
guest_purchase as (
  select count (*) filter(where customer_id is null) as total
  from sales
),
city_count as(
  select count(distinct city) as total
  from customers
),
sales_inner_join as(
  select count(c.customer_id) as total
  from sales as s
  join customers as c on s.customer_id=c.customer_id
),
customers_left_join as(
  select count (c.customer_id) as total
  from customers as c
  left join sales as s on c.customer_id=s.customer_id
),
customers_without_sales as(
  select count(c.customer_id) filter(where s.sale_id is NULL) as total
  from customers as c
  left join sales as s on c.customer_id=s.customer_id
),
products_without_sales as(
  select count(p.product_id) filter(where s.sale_id is NULL) as total
  from products as p
  left join sales as s on p.product_id=s.product_id
),
city_category as (
    select count(*) as total
    from (
        select distinct
            c.city,
            p.category
        from customers as c
        join sales as s on c.customer_id = s.customer_id
        join products AS p on s.product_id = p.product_id
      ) AS combinations
),
tartu_sales as(
  select count(*) filter(where c.city ='Tartu') as total
  from sales as s
  join customers as c on s.customer_id=c.customer_id
),
customers_without_sales_email as(
  select count(c.customer_id) as total
  from customers as c
  left join sales as s on c.customer_id=s.customer_id
  where
    s.sale_id is null
    and c.email is not null
),
parnu_footwear_sales as(
  select count(*) as total
  from (
    select
      c.city,
      p.category
    from sales as s
    join customers as c on s.customer_id=c.customer_id
    join products as p on s.product_id=p.product_id
    where c.city = 'Pärnu'
    and p.category = 'jalanõusid'
  ) as combination  
),
summary as(
select 
  'müüke' as metric,
  10118 as expected,
  total as my_result
from sales_count
union all
select 'külalisoste',988, total
from guest_purchase
union all
select 'linnad',12, total
from city_count
union all
select 'kliendi count inner',9130, total
from sales_inner_join
union all
select 'kliendi count left',9729, total
from customers_left_join
union all
select 'müügita kliendid',599, total
from customers_without_sales
union all
select 'müügita tooted',12, total
from products_without_sales
union all
select 'linn ja kategooria',60, total
from city_category
union all
select 'Tartu müügid',1764, total
from tartu_sales
union all
select 'Ostuta klient e-postiga',520, total
from customers_without_sales_email
union all
select 'Pärnu jalanõude müük',243, total
from parnu_footwear_sales
)
select
  metric,
  expected,
  my_result,
  my_result-expected as difference,
  case
    when my_result = expected then 'OK'
    else 'check'
  end as status
from summary;