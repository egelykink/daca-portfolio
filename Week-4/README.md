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

Nädal 4 eesmärk oli