-- ============================================================
-- DACA | NÄDAL 4 | GRUPITÖÖ |
-- ROLL: C	Inventuuristatistika (Inventory Statistics)
-- ÜLESANNE:	Analüüsi tootekategooriaid, laoseisu ja müüdud vs laos suhteid. Kasuta GROUP BY, HAVING ja window functions, et leida probleemsed kategooriad.
-- SISEND: products, sales
-- VÄLJUND: 3 SQL päringut + kokkuvõtlik tabel (kategooriate raport + soovitused)
-- ============================================================

-- ============================================================
-- Päring 1
-- Tootekategooriate koondandmed.
-- Koosta ülevaade kategooriate kaupa
-- ============================================================
select
  category as category,
  count(distinct(product_id)) as count_products,
  round(avg(retail_price),2) as avg_retail_price,
  min(retail_price) as min_retail_price,
  max(retail_price) as max_retail_price
from products
group by category
order by count_products; 

-- ============================================================
-- Päring 2
-- Müüdud vs laos
-- ============================================================
-- kategooriate lõikes
-- ============================================================
with product_sales as (
  select
    sale.product_id as product_id,
    sum(sale.quantity) as sold_quantity
   from sales as sale
   group by sale.product_id 
),
product_inventory as(
  select
    inv.product_id as product_id,
    sum(inv.quantity_available) as total_stock
  from inventory as inv
  group by inv.product_id
),
product_list as(
  select
    prod.category as category,
    prod.product_id as product_id,
    prod.product_name as product_name,
    coalesce(ps.sold_quantity,0) as sold_quantity,
    coalesce(pi.total_stock,0) as total_stock
  from products as prod
  left join product_sales as ps on prod.product_id=ps.product_id
  left join product_inventory as pi on prod.product_id=pi.product_id 
)
select
  category,
  count(product_id) as productID_count,
  sum(total_stock) as total_stock,
  sum(sold_quantity) as total_sold_qty,
  round(avg(sold_quantity),2) as avg_sold_qty
 from product_list 
group by category
having sum(sold_quantity) > 250
order by total_sold_qty desc;

-- ============================================================
-- Toodete lõikes
-- ============================================================
--Total stock and sale by product
with product_sales as (
  select
    sale.product_id as product_id,
    SUM(sale.quantity) as sold_quantity
  from sales as sale
  group BY sale.product_id
),
product_inventory as (
  select
    inv.product_id as product_id,
    SUM(inv.quantity_available) as total_stock
  from inventory as inv
  group BY inv.product_id
),
product_list as (
  select
    prod.category as category,
    prod.product_id as product_id,
    prod.product_name as product_name,
    COALESCE(ps.sold_quantity, 0) as sold_quantity,
    COALESCE(pi.total_stock, 0) as total_stock
  from products as prod
  left join product_sales as ps on prod.product_id = ps.product_id
  left join product_inventory as pi on prod.product_id = pi.product_id
)
select
  category,
  product_id,
  product_name,
  total_stock,
  sold_quantity
from product_list
order by sold_quantity desc;
-- ============================================================
-- Päring 3
-- Toodete järjestus kategooria sees 
-- kasuta window function'i:
-- ============================================================
select
  prod.category as category,
  prod.product_name as product_name,
  prod.retail_price as retail_price,
  row_number () over (partition by prod.category order by prod.retail_price desc, prod.product_id) as ranking
from products as prod
order by
  category,ranking

  -- ============================================================
select
  prod.category as category,
  prod.product_name as product_name,
  round(avg(prod.retail_price),2) as retail_price,
  coalesce(sum(sale.quantity),0) as sold_quantity,
  coalesce(sum(sale.total_price),0) as total_revenue,
  row_number () over (order by round(avg(prod.retail_price),2) desc,prod.product_id) as ranking
from products as prod
left join sales as sale on prod.product_id=sale.product_id
group by prod.category, prod.product_name , prod.product_id
order by
  ranking
-- ============================================================
-- Edasijõudnud
-- Toodete järjestus kategooria sees 
-- kasuta window function'i
-- millised tooted on TOP 3 igas kategoorias ja kuidas nende müük on jaotunud?
-- ============================================================
--Based on qty
-- ============================================================
with product_ranking as(
  select
    prod.product_id as productID,
    prod.product_name as product_name,
    prod.category as category,
    coalesce(sum(sale.quantity),0) as sold_quantity,
    coalesce(sum(sale.total_price),0) as total_revenue,
    row_number () over (partition by prod.category order by coalesce(sum(sale.quantity),0) desc, prod.product_id) as ranking
  from products as prod
  left join sales as sale on prod.product_id=sale.product_id
  group by
    prod.product_id,
    prod.product_name,
    prod.category
)
select
  category,
  productID,
  product_name,
  sold_quantity,
  total_revenue,
  ranking
from product_ranking
where ranking <= 3
order by category;

-- ============================================================
--Based on revenue
-- ============================================================
with product_ranking as(
  select
    prod.product_id as productID,
    prod.product_name as product_name,
    prod.category as category,
    coalesce(sum(sale.quantity),0) as sold_quantity,
    coalesce(sum(sale.total_price),0) as total_revenue,
    row_number () over (partition by prod.category order by coalesce(sum(sale.total_price),0) desc, prod.product_id) as ranking
  from products as prod
  left join sales as sale on prod.product_id=sale.product_id
  group by
    prod.product_id,
    prod.product_name,
    prod.category
)
select
  category,
  productID,
  product_name,
  sold_quantity,
  total_revenue,
  ranking
from product_ranking
where ranking <= 3
order by category;