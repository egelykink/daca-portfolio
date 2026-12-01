-- ============================================================
-- DACA | NÄDAL 4 | ISESEISEVTÖÖ |
-- CEO report
-- Teema: GROUP BY, HAVING , CTE
-- Küsimus: Kirjuta üks CTE-põhine päring, mis annab Kristile ülevaate TOP 5 linnast koos igakuise trendiga.
-- Andmebaas: UrbanStyle
-- ============================================================

-- ============================================================
--Ülevaade kuude kaupa TOP 5 linna
-- ============================================================
with city_sales_all as(
  select
    cust.city as city_a,
    sum(total_price) as revenue_all
  from sales as sale
  inner join customers as cust on sale.customer_id=cust.customer_id
  where sale_date >= date '2024-01-01'
  group by cust.city
  order by revenue_all desc
  limit 5
),
monthly_sales as(
  select
    cust.city as city_m,
    extract(year from sale_date) as year,
    extract(month from sale_date) as month,
    sum(sale.total_price) as revenue_month
  from sales as sale
  inner join customers as cust on sale.customer_id=cust.customer_id
  where city IN (
    select city_a
    from city_sales_all)
   and sale_date >= '2024-01-01' 
  group by
    cust.city,
    extract(year from sale_date),
    extract(month from sale_date)
)
select
  city_m,
  year,
  month,
  revenue_month
from monthly_sales
order by
  city_m,
  year,
  month;

-- ============================================================
-- TOP5 linna müük, tellimused
-- ============================================================
with city_sales as (
  select
    cust.city as city,
    count(distinct sale.sale_id) as orders,
    sum(sale.total_price) as total_revenue,
    round(avg(sale.total_price),2) as avg_order_value
  from customers as cust
  inner join sales as sale on cust.customer_id=sale.customer_id
  where sale.sale_date >= date '2024-01-01'
  group by cust.city
  having count(distinct sale.sale_id) > 5
),
company_sales as(
  select
    sum(total_price) as total_sales
  from sales
  where sale_date >= date '2024-01-01'
),
city_ranking as (
  select
    city,
    orders,
    total_revenue,
    avg_order_value,
    row_number() over (order by total_revenue desc) as ranking,
    total_sales,
    round((total_revenue / total_sales) *100.0,2) as revenue_share
  from city_sales
  cross join company_sales
)
select
  city,
  orders,
  total_revenue,
  avg_order_value,
  ranking,
  revenue_share
from city_ranking
where ranking <= 5
order by ranking;