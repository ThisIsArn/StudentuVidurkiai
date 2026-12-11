
# StudentuVidurkiai

Objektinio programavimo užduotis.

## Programos funkcionalumas

### v0.1

- Studentų duomenų įvedimas rankiniu būdu.
- Atsitiktinis pažymių generavimas.
- Studentų duomenų nuskaitymas iš failo.
- Galutinio pažymio skaičiavimas pagal vidurkį ir medianą.
- Studentų rūšiavimas pagal pavardę.

### v0.2

- Programos kodo išskaidymas į antraštinius ir realizacijos failus.
- Automatinis skirtingo dydžio studentų failų generavimas.
- Studentų rūšiavimas pagal vardą, pavardę, galutinį vidurkį arba medianą.
- Studentų skirstymas į dvi grupes:
  - Vargšiukai – galutinis pažymys mažesnis nei 5.
  - Kietiakai – galutinis pažymys didesnis arba lygus 5.
- Studentų grupių išvedimas į atskirus failus.
- Programos veikimo laiko matavimas.
- Failo atidarymo klaidų apdorojimas.

### v0.3

- Galimybė pasirinkti studentų duomenų konteinerį: `std::vector` arba `std::list`.
- Šabloninių funkcijų naudojimas siekiant išvengti programos kodo dubliavimo.
- Abiejų konteinerių palaikymas nuskaitant duomenis, skaičiuojant pažymius, rūšiuojant, skirstant studentus ir išvedant rezultatus.
- Studentų rūšiavimas naudojant `std::sort()` arba `list.sort()`, priklausomai nuo pasirinkto konteinerio.
- Studentų objektų adresų atmintyje išvedimas įvedant duomenis rankiniu būdu.
- Abiejų konteinerių spartos palyginimas naudojant vienodus duomenų failus.
- Atlikta 30 spartos bandymų ir apskaičiuoti jų rezultatų vidurkiai.
- Tyrimo rezultatų dokumentavimas lentelėmis, nuotraukomis ir išvadomis.

## Programos paleidimas

Kompiliavimas naudojant g++:

```bash
g++ main.cpp studentas.cpp failai.cpp -o main.exe
```

Programos paleidimas:

```bash
./main.exe
```

## Programos failai

- `main.cpp` – pagrindinė programos logika.
- `studentas.h` – studento struktūra ir funkcijų deklaracijos.
- `studentas.cpp` – pažymių skaičiavimo funkcijos.
- `failai.h` – darbo su failais funkcijų deklaracijos.
- `failai.cpp` – failų nuskaitymas, generavimas ir rezultatų išvedimas.

## Testavimo aplinka

- Procesorius: AMD Ryzen 5 4600H
- Operatyvioji atmintis: 16 GB DDR4, 3200 MHz
- Operacinė sistema: Windows
- Kompiliatorius: g++ (MSYS2 UCRT64)
- Papildomos kompiliatoriaus optimizacijos nenaudotos.

## Studentų failų generavimo tyrimas

| Studentų kiekis | Generavimo laikas (s) |
|----------------:|----------------------:|
|   1 000         |       0.0074055       |
|   10 000        |       0.0078576       |
|   100 000       |       0.0709941       |
|   1 000 000     |       0.768757        |
|   10 000 000    |       8.5172          |

## Programos spartos tyrimas

Visuose testuose studentai buvo rūšiuojami pagal vardą ir skirstomi į grupes pagal galutinį pažymį, apskaičiuotą naudojant vidurkį.

Kiekvieno dydžio failas buvo testuojamas tris kartus. Lentelėse pateikti trijų bandymų aritmetiniai vidurkiai.

Visi laikai pateikti sekundėmis.

| Studentų kiekis | Nuskaitymas | Skaičiavimas | Rūšiavimas | Skirstymas | Išvedimas |
|----------------:|------------:|-------------:|-----------:|-----------:|----------:|
| 1 000           | 0.003632    | 0.000244     | 0.001814   | 0.000456   | 0.018854  |
| 10 000          | 0.020201    | 0.002670     | 0.025734   | 0.003937   | 0.021702  |
| 100 000         | 0.174706    | 0.025183     | 0.324470   | 0.037670   | 0.186111  |
| 1 000 000       | 1.698693    | 0.244331     | 4.031287   | 0.406856   | 1.880890  |
| 10 000 000      | 18.127867   | 2.444800     | 48.183233  | 3.697363   | 19.554933 |

### Bendras išmatuotas operacijų laikas

| Studentų kiekis | Vidutinis laikas (s) |
|----------------:|---------------------:|
| 1 000           | 0.025001             |
| 10 000          | 0.074245             |
| 100 000         | 0.748140             |
| 1 000 000       | 8.262056             |
| 10 000 000      | 92.008197            |

Bendras vidutinis laikas apskaičiuotas sudedant penkių išmatuotų operacijų laikų vidurkius prieš juos suapvalinant.

## Tyrimo išvados

- Programa sėkmingai apdorojo visus penkis skirtingo dydžio studentų failus.
- Iš viso atlikta 15 programos spartos bandymų.
- Didėjant studentų kiekiui, didėja programos vykdymo laikas.
- Didesniuose duomenų rinkiniuose daugiausia laiko užima studentų rūšiavimas.
- Apdorojant 10 milijonų studentų, rūšiavimas sudarė apie 52,4 % bendro vidutinio išmatuoto operacijų laiko.
- 10 milijonų studentų apdorojimas vidutiniškai truko apie 92 sekundes.
- Skirstant studentus į dvi grupes, pastebėtas operatyviosios atminties naudojimo padidėjimas, nes studentų duomenys kopijuojami į papildomus vektorius.
- Programai baigus darbą, operatyviosios atminties naudojimas grįžo beveik į pradinį lygį.
- Pakartotinių bandymų metu studentų pasiskirstymas į grupes išliko vienodas.
- Atskirų bandymų rezultatai šiek tiek skyrėsi dėl sistemos apkrovos ir failų skaitymo bei rašymo spartos svyravimų.

Siekiant sumažinti atsitiktinių laiko svyravimų įtaką, kiekvieno dydžio failas buvo testuojamas tris kartus ir apskaičiuoti rezultatų vidurkiai.

## v0.3 – Konteinerių spartos tyrimas

### Tyrimo tikslas

Ištirti ir palyginti programos veikimo spartą naudojant du skirtingus C++ konteinerius: `std::vector` ir `std::list`.

### Tyrimo metodika

Tyrimui naudojami anksčiau v0.2 versijoje sugeneruoti studentų duomenų failai:

- 1 000 studentų
- 10 000 studentų
- 100 000 studentų
- 1 000 000 studentų
- 10 000 000 studentų

Su kiekvienu konteineriu ir kiekvienu failu atlikta po 3 bandymus. Iš viso atlikta 30 spartos bandymų.

Visų bandymų metu studentai rūšiuojami pagal vardą ir skirstomi į dvi kategorijas pagal galutinį pažymį, apskaičiuotą naudojant namų darbų vidurkį.

Matuojami programos veikimo etapai:

- Duomenų nuskaitymas iš failo.
- Galutinių pažymių skaičiavimas.
- Studentų rūšiavimas.
- Studentų skirstymas į dvi kategorijas.
- Rezultatų įrašymas į failus.

Laikas matuojamas naudojant `std::chrono::steady_clock`.

Galutiniams rezultatams naudojamas trijų bandymų aritmetinis vidurkis. Bendras laikas apskaičiuojamas sudedant penkių matuojamų etapų laikus.

### Testavimo sistemos parametrai

- Kompiuteris: Lenovo IdeaPad Gaming 3 15ARH05
- Procesorius (CPU): AMD Ryzen 5 4600H
- Operatyvioji atmintis (RAM): 16 GB
- Duomenų kaupiklis: SK Hynix HFM256GDHTNI-87A0B (256 GB SSD)
- Kompiliavimo aplinka: MSYS2 UCRT64
- Kompiliavimas: be papildomų optimizavimo parametrų

Naudota kompiliavimo komanda:

```bash
g++ main.cpp studentas.cpp failai.cpp -o main.exe
```

Visi bandymai atlikti tame pačiame kompiuteryje, naudojant tuos pačius duomenų failus ir vienodus programos nustatymus.

### Tyrimo rezultatai

Lentelėse pateikti trijų bandymų aritmetiniai vidurkiai. Visi laikai pateikti sekundėmis, suapvalinti iki šešių skaitmenų po kablelio.

#### std::vector

| Studentų kiekis | Nuskaitymas | Skaičiavimas | Rūšiavimas | Skirstymas | Išvedimas |
|----------------:|------------:|-------------:|-----------:|-----------:|----------:|
| 1 000           | 0.002418    | 0.000252     | 0.001954   | 0.000464   | 0.003646  |
| 10 000          | 0.025400    | 0.002947     | 0.026232   | 0.003932   | 0.020798  |
| 100 000         | 0.187981    | 0.024522     | 0.334960   | 0.040873   | 0.189366  |
| 1 000 000       | 1.758953    | 0.242378     | 4.089560   | 0.428981   | 1.837103  |
| 10 000 000      | 18.715867   | 2.429213     | 48.945600  | 3.808133   | 18.598233 |

#### std::list

| Studentų kiekis | Nuskaitymas | Skaičiavimas | Rūšiavimas | Skirstymas | Išvedimas |
|----------------:|------------:|-------------:|-----------:|-----------:|----------:|
| 1 000           | 0.002169    | 0.000287     | 0.000323   | 0.000385   | 0.003568  |
| 10 000          | 0.017430    | 0.003359     | 0.003883   | 0.003725   | 0.022310  |
| 100 000         | 0.175204    | 0.029826     | 0.055140   | 0.036690   | 0.195933  |
| 1 000 000       | 1.760873    | 0.297822     | 0.631965   | 0.360740   | 1.899870  |
| 10 000 000      | 17.654400   | 2.956853     | 7.835307   | 3.736143   | 18.748267 |

### Bendro išmatuoto operacijų laiko palyginimas

| Studentų kiekis | Vector (s) | List (s)  | List laiko sumažėjimas (%) |
|----------------:|-----------:|----------:|---------------------------:|
| 1 000           | 0.008735   | 0.006731  | 22.93 %                    |
| 10 000          | 0.079310   | 0.050707  | 36.07 %                    |
| 100 000         | 0.777702   | 0.492791  | 36.63 %                    |
| 1 000 000       | 8.356975   | 4.951270  | 40.75 %                    |
| 10 000 000      | 92.497047  | 50.930970 | 44.94 %                    |

Bendras vidutinis laikas apskaičiuotas sudedant penkių išmatuotų operacijų laikų vidurkius prieš juos suapvalinant.

Laiko sumažėjimas procentais apskaičiuotas pagal formulę:

`(Vector laikas - List laikas) / Vector laikas * 100 %`

### Studentų pasiskirstymas į grupes

| Studentų kiekis | Vargšiukai | Kietiakai |
|----------------:|-----------:|----------:|
| 1 000           | 370        | 630       |
| 10 000          | 3 830      | 6 170     |
| 100 000         | 39 198     | 60 802    |
| 1 000 000       | 390 131    | 609 869   |
| 10 000 000      | 3 897 138  | 6 102 862 |

Naudojant abu konteinerius ir kartojant bandymus, studentų pasiskirstymas į grupes išliko vienodas.

### v0.3 tyrimo išvados

- Abu konteineriai (`std::vector` ir `std::list`) sėkmingai apdorojo visus penkis skirtingo dydžio studentų duomenų failus.
- Iš viso atlikta 30 spartos bandymų, kurių metu apdoroti 66 666 000 studentų įrašų.
- Visuose tirtuose duomenų rinkiniuose bendras išmatuotas operacijų laikas buvo mažesnis naudojant `std::list`.
- Didėjant studentų kiekiui, bendro vykdymo laiko skirtumas tarp konteinerių didėjo.
- Apdorojant 10 milijonų studentų, `std::vector` operacijos vidutiniškai truko 92,50 s, o `std::list` – 50,93 s.
- Naudojant `std::list`, bendras išmatuotas 10 milijonų studentų apdorojimo laikas sumažėjo 44,94 %, sutaupant apie 41,57 s.
- Didžiausias konteinerių spartos skirtumas pastebėtas rūšiavimo etape. Rūšiuojant 10 milijonų studentų, `std::list` buvo apie 6,25 karto spartesnis.
- Galutinių pažymių skaičiavimas visuose tirtuose duomenų rinkiniuose buvo spartesnis naudojant `std::vector`.
- Duomenų nuskaitymo, skirstymo ir išvedimo laikų skirtumai buvo mažesni nei rūšiavimo laikų skirtumai.
- Abiejų konteinerių studentų skirstymo į grupes rezultatai sutapo.

### Konteinerių spartos skirtumų paaiškinimas

`std::vector` elementai saugomi vientisoje atminties srityje, todėl nuoseklus elementų pasiekimas leidžia efektyviau išnaudoti procesoriaus spartinančiąją atmintį. Tai gali paaiškinti spartesnį galutinių pažymių skaičiavimą.

`std::list` elementai saugomi atskiruose tarpusavyje susietuose mazguose. Rūšiuojant su `list.sort()`, keičiamos mazgų tarpusavio nuorodos, todėl nereikia perkelti pačių studentų objektų.

Naudojant `std::vector`, rūšiavimas atliekamas su `std::sort()`, kurio metu studentų objektai gali būti perkeliami arba sukeičiami vietomis.

Abiejų rūšiavimo algoritmų laiko sudėtingumas yra O(n log n), tačiau praktinė jų sparta priklauso nuo duomenų struktūros, objektų dydžio, algoritmo realizacijos ir kompiliatoriaus optimizacijų.

Šio tyrimo rezultatai rodo, kad konkrečioje programos realizacijoje ir testavimo aplinkoje `std::list` buvo efektyvesnis pagal bendrą išmatuotą operacijų laiką. Tačiau tai nereiškia, kad `std::list` visais atvejais yra spartesnis už `std::vector`.

### Studentų objektų adresai atmintyje

Įvedant studentų duomenis rankiniu būdu, programa kartu su studentų duomenimis išveda jų objektų adresus operatyviojoje atmintyje.

#### std::vector

![Vector objektų adresai](screenshots/vector_atmintis.png)

Naudojant `std::vector`, studentų objektai saugomi vientisoje atminties srityje. Atlikto bandymo metu gretimų studentų objektų adresai skyrėsi 112 baitų.

#### std::list

![List objektų adresai](screenshots/list_atmintis.png)

Naudojant `std::list`, studentų objektai saugomi atskiruose susietuose mazguose, todėl jų adresai nebūtinai yra nuoseklūs.

Pateikti pavyzdžiai iliustruoja skirtingą konteinerių elementų išdėstymą atmintyje. Objektų adresai kiekvieno programos paleidimo metu gali skirtis.

### Spartos bandymų nuotraukos

Pateikiamos pasirinktų spartos bandymų nuotraukos, kuriose matomi atskirų programos operacijų vykdymo laikai.

#### 1 000 000 studentų – std::vector

![Vector 1000000](screenshots/vector_1000000.png)

#### 1 000 000 studentų – std::list

![List 1000000](screenshots/list_1000000.png)

#### 10 000 000 studentų – std::vector

![Vector 10000000](screenshots/vector_10000000.png)

#### 10 000 000 studentų – std::list

![List 10000000](screenshots/list_10000000.png)

Nuotraukose pateikti pavienių bandymų rezultatai, o tyrimo lentelėse – trijų bandymų aritmetiniai vidurkiai.