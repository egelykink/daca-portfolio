# Nädal 5: Visualiseerimise disain

## Iseseisev töö 

1. Miks see projekt olemas on?

UrbanStyle valmistub investoritele esitlema ettevõtte käekäiku. Müügiandmetest on vaja kiiresti vastuseid küsimustele: kas müügitulu kasvab, millised tooted müüvad kõige paremini, kus müük toimub ning kas turunduskuludega kaasneb kasv?

2. Mida ma tegin?

Kavandasin Power BI jaoks ühe interaktiivse dashboard’i. Valisin müügitulu trendi näitamiseks joondiagrammi, toodete võrdlemiseks tulpdiagrammi, linnade müügiosakaalude jaoks sektordiagrammi ning turunduskulu ja müügikasvu suhte uurimiseks hajuvusdiagrammi. Valisin põhinäitajateks müügitulu koos kasvuprotsendiga, keskmise ostukorvi väärtuse ja klientide arvu. Filtriteks kavandasin perioodi, linna ja tootekategooria; vaikevaates kuvatakse viimased 12 kuud ning kõik linnad ja kategooriad.

3. Mida see näitab ja milline on mõju?

Kavand seab esikohale müügitulu kasvu ning aitab seejärel uurida, millised tooted ja linnad müüki veavad. Filtrid võimaldavad sama vaadet eri perioodide ja kategooriate lõikes kasutada. Turunduskulude ja kasvu võrdlus aitab seoseid uurida, kuid põhjusliku mõju hindamiseks on vaja kampaaniatele omistatud müügi või klientide andmeid.

**Eeldatav äriväärtus: investor saab ettevõtte põhinäitajatest kiire ülevaate ning pääseb vajadusel detailidesse ilma eraldi aruandeid avamata.**


## Grupitöö

Nädal 5 eesmärk oli luua UrbanStyle'i andmete põhjal erinevatele ettevõtte osapooltele sobivad Power BI dashboard'id ning koondada nende peamised tulemused investorile mõeldud ülevaatesse.  
Mina valmistasin Roll-B: Marketing Dashboardi

1. Mida tegin
- Otsisin vastust küsimusele kas turundus ja kliendihankimine toimivad?
- Kasutasin UrbanStyle andmebaasi ühendusi Power BI , sales ja customers tabelid.
- Analüüsisin müügikanaleid, klientide registreerumist, esimest ostu ning korduvoste.

2. Mida leidsin
- Olulisemad tulemused:

| # | Mõõdik                            | Tulemus |
|---|-----------------------------------|---------|
| 1 | Registreeritud kliente            | 3 150   |
| 2 | Ostnud kliente                    | 2 551   |
| 3 | Ostuta registreeritud kliente     | 599     |
| 4 | Ostu sooritanud klientide osakaal | 80,98%  |
| 5 | Ühekordse ostuga kliendid         | 469     |
| 6 | Korduvostuga kliendid             | 2 082   |
| 7 | Korduvostu määr                   | 81,62%  |

- Minu tähelepanek: registreerumine ei tähenda automaatselt ostu. Turunduse hindamiseks oleks vaja jälgida, kui suur osa uutest registreerunutest teeb hiljem esimese ostu ning millised kanalid toovad kõige väärtuslikumaid kliente.
- Oluline piirang on see, et meil puudusid kampaaniakulud ja kliendihankimise kulud. Seetõttu ei saa olemasolevate andmete põhjal arvutada kampaaniate tegelikku ROI-d ega CAC-i (kliendi omandamise kulu).
- Keskmine aeg registreerimisest esimese ostuni oli 524,19 päeva ning mediaan 453 päeva. Need tulemused tundusid äriliselt ebaharilikud. Kuna müügiandmed algavad alles 2023. aastast, ei pruugi andmestikus kajastuv esimene ost olla kliendi tegelik esimene ost. Ehk meil on puudulikud müügiandmed.
- Korduvostu määr 81,62% kirjeldab vähemalt kahe müügitehinguga kliente olemasolevas andmestikus. See ei tõenda iseenesest klientide pikaajalist lojaalsust ega regulaarset ostukäitumist.  

##




- *AI kasutamine: Kasutasin see nädal AI'd õpetaja rollis arutamaks koolitusel käsitletavaid teemasid, abiks DAX valemite kontrollimisel ja loomisel kus teadmisest puudu jäi.*
