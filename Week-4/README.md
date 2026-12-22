# Nädal 4: SQL agregatsioon

## Iseseisev töö 

1. Äriküsimus:  
- Kuidas muuta 10 118 müügirida 10 võtmenumbriks, millega CEO saab otsuseid teha?
- UrbanStyle'i projekti eesmärk on analüüsida ettevõtte müügiandmeid ning muuta need äriliste otsuste tegemiseks kasulikuks informatsiooniks.

2. Mida tegin:  
- Projekti käigus töötasin UrbanStyle'i andmebaasiga, mis sisaldab muu hulgas järgmisi tabeleid:
    - sales – müügitehingud ja tellimuste info
    - customers – klientide andmed
    - poducts – toodete ja kategooriate info  
- Andmete analüüsimiseks ja töötlemiseks kasutasin PostgreSQL-i ning kirjutasin SQL-päringuid Supabase'i keskkonnas. Projekti failide haldamiseks kasutasin VS Code'i ja GitHubi.  
- Ühendasin erinevaid andmetabeleid JOIN-lausete abil.
- Kasutasin GROUP BY- ja agregaatfunktsioone müügitulemuste koondamiseks.
- Rakendasin WHERE- ja HAVING-tingimusi andmete ning koondtulemuste filtreerimiseks.
- Analüüsisin müügitulu muutumist kuude lõikes, kasutades DATE_TRUNC()-funktsiooni ja LAG()-aknafunktsiooni.
- Koostasin CTE-de (WITH) ja CASE WHEN-lausete abil klientide segmenteerimise analüüsi.
- Kasutasin ROW_NUMBER()-aknafunktsiooni toodete ja linnade järjestamiseks müügitulemuste põhjal.
- Koostasin juhtimisraporti päringu, mis toob esile viis suurima müügituluga linna ning nende osakaalu ettevõtte kogukäibest.


3. Töö tulemusena on võimalik:
- Jälgida müügitulu muutumist kuude lõikes ning märgata kasvu- ja langusperioode.
- Tuvastada kõige edukamad tooted ja tootekategooriad.
- Võrrelda linnade müügitulemusi ning hinnata nende panust ettevõtte kogukäibesse.
- Leida suurema ostumahuga kliendid ja jaotada kliendid väärtuspõhistesse segmentidesse.
- Tuvastada andmekvaliteedi probleeme, mis võivad mõjutada müügiaruannete usaldusväärsust.

### Müük kategooriate lõikes:
| category      | total_quantity | total_revenue | avg_unit_price | check_total_revenue | weighted_unit_price | revenue_difference |
| ------------- | -------------- | ------------- | -------------- | ------------------- | ------------------- | ------------------ |
| jalanõusid    | 3737           | 774034.75     | 215.89         | 807385.21           | 216.05              | -33350.46          |
| meeste_riided | 4121           | 749798.72     | 189.73         | 785356.73           | 190.57              | -35558.01          |
| naiste_riided | 3604           | 686464.24     | 199.19         | 712176.92           | 197.61              | -25712.68          |
| aksessuaarid  | 3231           | 393035.82     | 124.40         | 406527.85           | 125.82              | -13492.03          |
| laste_riided  | 3686           | 305844.45     | 85.11          | 314734.30           | 85.39               | -8889.85           |


## Grupitöö

Nädal 4 eesmärk oli analüüsida tootekategooriaid , sellel nädalal olin ROLL C - inventuuristatistika  

1. Mida tegin 
- Kasutasin Urbanstyle'i andmebaasis olevaid tabeleid : products, sales ja lisaks inventory.
- Kasutatud SQL-tehnikad:
    - GROUP BY 
    - HAVING
    - ROW_NUMBER ja OVER (PARTITION)
    - CTE'sid

2. Leidsin
- Meil on 5 erinevat tootekategooriat
- Meil on toodete nimekirjas 362 toodet millest 12 ei osale ei müügis ega varudes.
- Kõige müüdavaim toode on meeste riided  4 121 ühikut 18 379 ühikust.
- Laoseis näitab väga suurt laovaru : 376 785 ühikut kõikide toodete peale kokku.
- Otsin TOP3 tooteid igas kategoorias.

##

| category      | productid | product_name                               | sold_quantity | total_revenue | ranking |
| ------------- | --------- | ------------------------------------------ | ------------- | ------------- | ------- |
| aksessuaarid  | 1236      | Stiilne puust müts                         | 78            | 16059.42      | 1       |
| aksessuaarid  | 1086      | Praktiline nahkne sõrmus                   | 75            | 10313.43      | 2       |
| aksessuaarid  | 1119      | Boheemlaslik kangast kangasvöö             | 70            | 12717.60      | 3       |
| jalanõusid    | 1033      | Moodne seemisnahkne oxfordid               | 83            | 18377.86      | 1       |
| jalanõusid    | 1198      | Õhuline sünteetiline kõrge kontsaga kingad | 79            | 21295.56      | 2       |
| jalanõusid    | 1258      | Minimalistlik seemisnahkne chelsea botased | 71            | 5993.11       | 3       |
| laste_riided  | 1230      | Minimalistlik villane pühapäevakleit       | 81            | 4458.24       | 1       |
| laste_riided  | 1222      | Luksuslik softshell komplekt               | 80            | 2023.12       | 2       |
| laste_riided  | 1083      | Vintage villane püksid                     | 73            | 4977.66       | 3       |
| meeste_riided | 1060      | Luksuslik puuvillane linane särk           | 73            | 17981.46      | 1       |
| meeste_riided | 1318      | Elegantne flanellne cargo püksid           | 73            | 15944.66      | 2       |
| meeste_riided | 1036      | Praktiline puuvillane ülikond              | 72            | 8789.12       | 3       |
| naiste_riided | 1305      | Sportlik siidine cargo püksid              | 77            | 3909.29       | 1       |
| naiste_riided | 1137      | Soe džersii cargo püksid                   | 74            | 14390.04      | 2       |
| naiste_riided | 1238      | Minimalistlik džersii chino püksid         | 72            | 4945.64       | 3       |