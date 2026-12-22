# Nädal 6: Visualiseerimise andmed

## Iseseisev töö 

1.  Ärikontekst
- Projekti eesmärk oli analüüsida ja visualiseerida jaekaubandusettevõtte müügi-, kliendi- ja laoseisuandmeid, et saada ülevaade ettevõtte müügitulemustest, klientide ostukäitumisest ning laovarude olukorrast.
- Analüüsi käigus vaadeldi müügitulu ja selle muutumist ajas, klientide registreerumist ja ostuaktiivsust, müügikanalite ning asukohtade tulemusi ja laoseisu erinevates müügikohtades. Ettevõtte müügikohad hõlmavad Tallinna, Tartu ja Pärnu kauplusi ning veebipoodi.
- Projekti tulemusena valmisid erinevatele ärilistele vaatenurkadele suunatud Power BI aruanded, mis aitavad andmetel põhinevat ülevaadet ettevõtte tegevusest paremini mõista.

2. Kasutatud tööriistad ja andmeallikate kirjeldus
- **PostgreSQL** – andmete päringuteks, analüüsimiseks, ühendamiseks ja puhastamiseks.
- **Supabase** – andmebaasi majutamiseks ja sellele ligipääsuks.
- **Power BI** – andmete modelleerimiseks, mõõdikute loomiseks ning interaktiivsete aruannete ja visualiseeringute koostamiseks.
- **DAX** – Power BI mõõdikute ja arvutuste loomiseks.
- **Visual Studio Code** – SQL-päringute ja projekti failidega töötamiseks.
- **Git ja GitHub** – projektifailide haldamiseks, versioonikontrolliks ja projekti dokumenteerimiseks.

Analüüs põhines Supabase'is asuval relatsioonilisel andmebaasil. Peamised analüüsis kasutatud tabelid olid:  

- `sales` – müügitehingud, müügikuupäevad, kogused ja hinnad.
- `customers` – klientide andmed ja registreerimiskuupäevad.
- `products` – toodete andmed ja kategooriad.
- `inventory` – toodete laoseisud erinevates asukohtades.

3. Peamised leiud

- Müügitulu oli 2024. aastal ligikaudu 1,47 miljonit eurot, võrreldes 2023. aasta ligikaudu 1,23 miljoni euroga. Aastane kasv oli umbes 19,08%.
- Müügiandmestikus oli kokku 10 118 müügitehingut.
- 988 müügitehingut olid seotud külalisklientidega ehk kliendi tunnus puudus.
- Klientide analüüs näitas, et 599 registreeritud klienti ei olnud ostu sooritanud.
- Müügiandmetes esines negatiivseid väärtusi. Kokku tuvastati 195 negatiivse kogusummaga müügirida, mistõttu oli oluline andmekvaliteeti enne tulemuste tõlgendamist kontrollida.
- Laoseisu analüüsis leiti negatiivseid laokoguseid, mis viitavad võimalikele erinevustele laoseisu arvestuses või andmete kvaliteediprobleemidele.
- Tuvastati ka toodete ja klientide duplikaatkirjeid. Toodete puhul leiti 12 duplikaatide gruppi, mille andmeid kontrolliti enne puhastamist.

*Visuaal.pdf kaustas Individual: week5_dashboard_update.pdf*





## Grupitöö

1. Mida tegin  

- 6.nädala grupitöö ülesandel keskendusin UrbanStyle'i müügiandmete visualiseerimisele Power BI-s. Eesmärk oli luua müügikohtade põhised juhtimisvaated, mis aitavad jälgida müügitulemusi, klientide ostukäitumist ja toetavad andmepõhiste otsuste tegemist.
- Minu põhiroll oli **A: Tallinna kaupluse dashboard**. Lisaks vaatasin üle Pärnu, Tartu ja e-poe dashboard'id, et kontrollida nimetuste, mõõdikute ja visuaalide järjepidevust.

2. Mida leidsin  

- Tallinna kaupluse dashboard - Dashboard koostati Tallinna kaupluse andmete põhjal ning lehele rakendati Tallinna müüki piirav filter.
- Dashboardile lisati: 
    - igakuise müügitulu trend 2023. ja 2024. aasta kohta; 
    - Tallinna kaupluse TOP 5 toodet müügitulu järgi; 
    - klientide jaotus ostukäitumise alusel.
- Kliendid jaotati kolme segmenti: 
    - **Suurklient:** müügitulu üle 500 € ja vähemalt 6 tellimust; 
    - **Aktiivne klient:** müügitulu üle 200 € või vähemalt 4 tellimust; 
    - **Tavaklient:** ülejäänud kliendid.
- Annotatsioonid ja viitejoon
    -   Igakuise müügitulu diagrammile lisati annotatsioon 2024. aasta detsembri kohta, mis oli vaadeldud perioodi tugevaim müügikuu (ligikaudu 64 000 €).
    -   Kliendisegmentide diagrammile lisati annotatsioon suurklientide arvu ja osakaalu kohta: 24 klienti ehk ligikaudu 0,8% segmenteeritud klientidest.
    -   Müügitulu trendile lisati perioodi keskmist kuumüügitulu näitav viitejoon.

##
| Mõõdik                                  | Tulemus |
|-----------------------------------------|---------|
| Müügitulu 2024                          | 534tuh  |
| Müügitulu 2023                          | 482tuh  |
| Müügitulu aastane kasv 24 vs 23         | 10,75%  |
| Keskmine arve summa: ligikaudu 2023     | 285 €   |
| Keskmine arve summa: ligikaudu 2024     | 288 €   |
| Aktiivsed kliendid 2023                 | 1031    |
| Aktiivsed kliendid 2024                 | 1126    |
| Aktiivsete klientide arvu kasv 24 vs 23 | 9,21 %  |


##

- *AI kasutamine: Kasutasin see nädal AI'd õpetaja rollis arutamaks koolitusel käsitletavaid teemasid, abiks DAX valemite kontrollimisel ja loomisel kus teadmisest puudu jäi.*