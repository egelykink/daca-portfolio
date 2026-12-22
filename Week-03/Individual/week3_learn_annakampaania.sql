--=======================================
-- LEARN: N3 töövihik
--=======================================

--=======================================
-- ANNA KAMPAANIA PLAAN
--=======================================

--=======================================
-- Päring 1. Parimad kliendid koos kategooriaga
-- Tulemus (arv või esimene rida): Parim klient on Tiina Pärn kategoorias jalanõud.
--=======================================
select
  c.first_name ||' '|| c.last_name as nimi,
  p.category as toote_kategooria,
  sum(sale.total_price) as summa
from sales as sale
inner join customers as c on sale.customer_id = c.customer_id
inner join products as p on sale.product_id = p.product_id
group by
  nimi,
  category
order by summa desc
limit 20;

--=======================================
-- Päring 2. Ostuta kliendid linnade kaupa
-- Tulemus (arv või esimene rida): 599
--=======================================
select
  c.customer_id as customerID,
  c.first_name||' '|| c.last_name as full_name,
  c.city as city
from customers as c
left join sales as s on c.customer_id = s.customer_id
where
  s.sale_id is null
group by
  customerID,
  full_name,
  city;

--=======================================
-- Päring 3. Müümata tooted kategooriate kaupa
-- Tulemus (arv või esimene rida): 12
--=======================================
select
  p.product_name,
  p.category,
  sum(s.quantity)
from products as p
left join sales as s on p.product_id = s.product_id
where s.sale_id is null
group by 
  p.category,
  p.product_name