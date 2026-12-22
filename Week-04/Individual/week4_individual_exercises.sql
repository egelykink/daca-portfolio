-- ============================================================
-- DACA | NÄDAL 4 | ISESEISEVTÖÖ |
-- SQL Agregatsioon
-- Teema: GROUP BY, HAVING , CTE
-- Küsimus: Kuidas muuta 10 118 müügirida 10 võtmenumbriks, millega CEO saab otsuseid teha?
-- Andmebaas: UrbanStyle
-- ============================================================

-- ============================================================
-- Ülesanne: 1B - Kirjuta ise päring, mis näitab müüki linnade kaupa.
-- Millises linnas on kõige suurem kogukäive? - Tallinn
-- Kas linn, kus on enim tellimusi, on ka kõige suurema käibega? - Jah
-- Mis võiks seda erinevust seletada? - Tallinna kliendibaas on suurem kui teistes linnades.
-- ============================================================
select
  cust.city as city,
  count(sale.sale_id) as orders,
  round(avg(total_price),2) as avg_amount,
  sum(total_price) as total_revenue
from sales as sale
inner join customers as cust on sale.customer_id = cust.customer_id
group by
  cust.city
order by
  total_revenue desc;

-- ============================================================
-- Ülesanne: 1C - Mõtle äriküsimusele, millele GROUP BY aitab vastata. Kirjuta päring ja analüüsi tulemust.
-- Müük nädalapäevade kaupa (millal ostetakse enim?)
-- Toodete arv kategooriate kaupa
-- ============================================================
select
  extract(year from sale_date) as year,
   case
    when extract(isodow FROM sale_date) = 1 then 'Monday'
    when extract(isodow FROM sale_date)  = 2 then 'Tuesday'
    when extract(isodow FROM sale_date)  = 3 then 'Wednesday'
    when extract(isodow FROM sale_date)  = 4 then 'Thursday'
    when extract(isodow FROM sale_date) = 5 then 'Friday'
    when extract(isodow FROM sale_date)  = 6 then 'Saturday'
    else 'Sunday'
  end as day_text,
  sum(total_price) as total_revenue
from sales
group by year, extract(isodow FROM sale_date)
order by year, extract(isodow FROM sale_date);
============================================================
select
  prod.category as category,
  count(distinct prod.product_id),
  sum(sale.quantity) as total_quantity,
  sum(sale.total_price) as total_revenue,
  round(avg(sale.unit_price),2) as avg_unit_price,
  sum(sale.quantity * sale.unit_price) as check_total_revenue,
  round(sum(sale.quantity * sale.unit_price)/ NULLIF(sum(sale.quantity),0),2) as weighted_unit_price,
  sum(sale.total_price) - sum(sale.quantity * sale.unit_price) as revenue_difference
from sales as sale
inner join products as prod on sale.product_id = prod.product_id
group by prod.category
order by total_revenue desc;

-- ============================================================
-- Ülesanne: 2A - leia kliendid, kes on ostnud üle 500€
-- Mitu klienti ületas 500€ piiri? 1722 klienti
-- Kes on TOP 3 klienti? Tiina Pärn, Priit Rand, Kevin Org
-- Kui muudad piiri 1000€ peale, mitu jääb? 936
-- ============================================================
select
  cust.customer_id as customerID,
  cust.first_name ||' '|| cust.last_name as name,
  cust.city as city,
  sum(sale.total_price) as total_revenue,
  sum(sale.quantity * sale.unit_price) as check_total_revenue,
  sum(sale.total_price) - sum(sale.quantity * sale.unit_price) as revenue_difference
from sales as sale
inner join customers as cust on sale.customer_id=cust.customer_id
group by
  cust.customer_id,
  cust.first_name,
  cust.last_name,
  cust.city
having sum(sale.total_price) > 500
order by total_revenue desc;

-- ============================================================
-- Ülesanne: 2B - Kirjuta päring, mis leiab tooted, kus kategoorias on müüdud üle [vali ise piir] ühiku.
-- Milline kategooria müüb kõige rohkem ühikuid? meeste_riided
-- Milline on kõige kõrgema keskmise hinnaga kategooria? jalanõud
-- Kas kallim kategooria müüb ka rohkem? Miks / miks mitte? Ei
-- ============================================================
select
  prod.category as category,
  sum(sale.quantity) as sold_qty,
  count(distinct(sale.product_id)) as diff_products,
  round(avg(prod.retail_price),2) as avg_retail_price
from products as prod
inner join sales as sale on prod.product_id=sale.product_id
group by
  prod.category
having sum(sale.quantit) > 50
order by sold_qty desc;

-- ============================================================
-- Ülesanne: 2C- Kirjuta päring, mis kasutab NII WHERE-d KUI KA HAVING-ut koos. 
-- Mõtle äriküsimusele, kus sul on vaja filtreerida nii üksikuid ridu kui ka gruppe.
-- ============================================================
select
  date_trunc('month',sale_date) as month,
  count(sale_id) as orders,
  sum(total_price) as total_revenue
from sales
where 
  sale_date >= date '2024-01-01'
  and sale_date < date '2024-04-01'
group by month
having sum(total_price) > 5000
order by month;

-- ============================================================
-- Ülesanne: 3A - CTE päring, mis arvutab kuu käive ja kasvu
-- Milline kuu näitas suurimat kasvu protsentides? 2024-06
-- Milline kuu näitas langust? 2024-08 alates
-- Miks on esimese kuu kasv NULL? sest sellele eelnevat kuud ei ole olemas.
-- ============================================================
with monthly_sales as (
  select
    date_trunc('month', sale_date) as month,
    sum(total_price) as total_revenue
  from sales
  where sale_date >= date '2024-01-01'
  group by month
)
select
  month,
  total_revenue,
  lag(total_revenue) over (order by month) as previous_month,
  total_revenue - lag(total_revenue) over (order by month) as revenue_diff,
  round(100.0 * (total_revenue - lag(total_revenue) over (order by month))/ nullif(lag(total_revenue) over (order by month),0),2) as growth_percent
from monthly_sales
order by month;

-- ============================================================
-- Ülesanne: 3B - Kirjuta ise CTE-põhine päring, mis segmenteerib kliendid VIP / Aktiivne / Tavaline tasemetesse.
-- ============================================================
with customer_purchase as (
    select
      cust.customer_id as customerID,
      cust.first_name ||' '|| cust.last_name as name,
      cust.city as city,
      count(sale.sale_id) as orders,
      sum(total_price) as total_revenue
    from customers as cust
    inner join sales as sale on cust.customer_id=sale.customer_id
    group by
      cust.customer_id,
      cust.first_name,
      cust.last_name,
      cust.city
)
select
  name,
  city,
  orders,
  total_revenue,
  case 
    when total_revenue > 1000 then 'VIP'
    when total_revenue > 500 then 'Active'
    else 'regular'    
  end as segment
from customer_purchase
order by total_revenue desc;
-- ============================================================
--Mitu klienti on igas segmendis
--VIP: 936
--Aktiivne: 828
--Tavaline: 786
-- ============================================================
with customer_purchase as (
  select
    cust.customer_id as customerID,
    cust.first_name ||' '|| cust.last_name as name,
    cust.city as city,
    count(sale.sale_id) as orders,
    sum(total_price) as total_revenue
  from customers as cust
  inner join sales as sale on cust.customer_id=sale.customer_id
  group by
    cust.customer_id,
    cust.first_name,
    cust.last_name,
    cust.city
),
customers_segment as (
  select
    customerID,
    name,
    city,
    orders,
    total_revenue,
  case 
    when total_revenue > 1000 then 'VIP'
    when total_revenue > 500 then 'Active'
    else 'regular'    
  end as segment
from customer_purchase
)
select
  segment,
  count (*) as customers,
  round(avg(total_revenue),2)  as avg_revenue
from customers_segment
group by segment
order by customers desc;

-- ============================================================
-- Ülesanne: 3C -  Kasuta ROW_NUMBER() funktsiooni, et leida iga kategooria TOP 3 toodet müüdud koguse järgi.
-- ============================================================
with product_sales as (
  select
    prod.category as category,
    prod.product_name as product_name,
    sum(sale.quantity) as sales_quantity,
    row_number() over(partition by prod.category order by sum(sale.quantity) desc) as ranking
  from products as prod
  inner join sales as sale on prod.product_id=sale.product_id
  group by 
    prod.category,
    prod.product_name 
)
select
  category,
  product_name,
  sales_quantity,
  ranking
from product_sales
where ranking <= 3
order by
  category,
  ranking;