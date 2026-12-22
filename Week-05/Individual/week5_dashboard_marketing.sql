-- ============================================================
-- DACA | NÄDAL 5 | GRUPITÖÖ |
-- ROLL: B	Marketing Dashboard 
-- ÜLESANNE: Anna tahab näha, millised müügikanalid toovad kõige rohkem kliente ja müüki. Loo marketing dashboard, mis näitab kanalite efektiivsust ja kliendihankimise mustrit
-- SISEND: customer, sales
-- VÄLJUND: PBI dashboard
-- ============================================================

--=======================================
-- Kontrollin olemas olevaid channeleid
--=======================================
select distinct channel
from sales
order by channel;


--=======================================
-- Müük kanalite lõikes
--=======================================
select
  channel as kanal,
  count(distinct customer_id) as unikaalseid_kliente,
  count(sale_id) as ostude_arv,
  sum(total_price) as kogumüük
from sales
where sale_date >= date '2023-01-01'
and sale_date < date '2025-01-01'
group by channel
order by kogumüük desc;

--=======================================
-- Registreerinud kliendid kõik
--=======================================
select count(*) from customers

--=======================================
-- Registreerinud kliendid kuu järgi
--=======================================
select
  date_trunc('month',registration_date) as registreerimis_kuu,
  count(*) as klientide_arv
from customers
where registration_date >= date '2023-01-01'
and registration_date < date '2025-01-01'
group by registreerimis_kuu
order by registreerimis_kuu;

--=======================================
-- Kliendid kes on ostnud ja ostu %
--=======================================
with customer_count as (
  select
    count(distinct c.customer_id) filter(where s.sale_id is not null) as ostu_sooritanud,
    count(distinct c.customer_id) as klient_kõik
from customers as c
left join sales as s on s.customer_id=c.customer_id
)
select 
  ostu_sooritanud,
  klient_kõik,
  round(100.0*ostu_sooritanud/nullif(klient_kõik,0),2) as ostu_protsent
from customer_count; 
 
--=======================================
-- Esimene andmestikus registreeritud ost
--=======================================
with min_sales_date as (
  select
    sale_date as müügikuupäev,
    customer_id as kliendiID,
    row_number() over (partition by customer_id order by sale_date) as rank
  from sales
  group by sale_date, customer_id
)
select
  date_trunc('month', müügikuupäev) as kuu,
  count(kliendiID) as kliendi_arv
from min_sales_date
where rank = 1
group by kuu
order by kuu

--=======================================
-- Tagasi tulevad kliendid ja selle %
--=======================================
with
  customer_sales as (
    select
      c.customer_id,
      count(s.sale_id) as sale_count
    from customers as c
    left join sales as s on s.customer_id = c.customer_id
    group by c.customer_id
  )
select
  count(*) filter (where sale_count > 0) as ostu_sooritanud,
  count(*) filter (where sale_count > 1) as korduvost,
  round(100.0* count(*) filter (where sale_count > 1)/nullif(count(*) filter (where sale_count > 0),0),2) as korduvost_protsent
from customer_sales;