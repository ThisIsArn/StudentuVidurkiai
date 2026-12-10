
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

Visi laikai pateikti sekundėmis.

| Studentų kiekis | Nuskaitymas | Skaičiavimas | Rūšiavimas | Skirstymas | Išvedimas |
|----------------:|------------:|-------------:|-----------:|-----------:|----------:|
| 1 000           | 0.002115    | 0.000241     | 0.001844   | 0.000486   | 0.003926  |
| 10 000          | 0.018437    | 0.002934     | 0.025632   | 0.004121   | 0.023576  |
| 100 000         | 0.173409    | 0.024789     | 0.335693   | 0.037492   | 0.182622  |
| 1 000 000       | 1.692280    | 0.241890     | 3.977910   | 0.404504   | 1.943870  |
| 10 000 000      | 18.315300   | 2.488610     | 48.451900  | 3.914660   | 22.023900 |

### Bendras išmatuotas operacijų laikas

| Studentų kiekis | Laikas (s) |
|----------------:|-----------:|
| 1 000           | 0.008611   |
| 10 000          | 0.074701   |
| 100 000         | 0.754005   |
| 1 000 000       | 8.260454   |
| 10 000 000      | 95.194370  |

Bendras laikas apskaičiuotas sudedant penkių išmatuotų operacijų laikus.

## Tyrimo išvados

- Programa sėkmingai apdorojo visus penkis skirtingo dydžio studentų failus.
- Didėjant studentų kiekiui, didėja programos vykdymo laikas.
- Didesniuose duomenų rinkiniuose daugiausia laiko užima studentų rūšiavimas.
- Apdorojant 10 milijonų studentų, rūšiavimas sudarė apie 51 % bendro išmatuoto operacijų laiko.
- Skirstant 10 milijonų studentų į dvi grupes, pastebėtas didelis operatyviosios atminties naudojimas, nes studentų duomenys kopijuojami į papildomus vektorius.
- Visų testų metu studentai buvo sėkmingai suskirstyti į dvi grupes.

Kiekvieno dydžio failas buvo testuojamas vieną kartą, todėl rezultatai gali šiek tiek skirtis pakartojus tyrimą.
