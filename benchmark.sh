
#!/usr/bin/env bash

set -euo pipefail

export LC_ALL=C

program="./build/StudentuVidurkiai.exe"
rezultatai="benchmark_results"

mkdir -p "$rezultatai"

csv="$rezultatai/rezultatai.csv"

echo "Studentai,Konteineris,Strategija,Bandymas,Nuskaitymas,Skaiciavimas,Rusiavimas,Skirstymas,Irasymas,AtmintisPries,AtmintisPo,AtmintiesPokytis,Vargsiukai,Kietiakai" > "$csv"

viso=81
atlikta=0

for dydis in 1000 10000 100000 1000000 10000000; do
    for konteineris in 1 2; do

        if [ "$konteineris" -eq 1 ]; then
            pavadinimas="Vector"
        else
            pavadinimas="List"
        fi

        for strategija in 1 2 3; do

            # Praleidziama leta antra Vector strategija
            if [ "$konteineris" -eq 1 ] &&
               [ "$strategija" -eq 2 ] &&
               [ "$dydis" -gt 10000 ]; then
                continue
            fi

            for bandymas in 1 2 3; do

                log="$rezultatai/${dydis}_${pavadinimas}_S${strategija}_${bandymas}.txt"

                echo "[$((atlikta + 1))/$viso] $dydis | $pavadinimas | S$strategija | Bandymas $bandymas"

                printf '%s\n' \
                    "$konteineris" \
                    "2" \
                    "generuoti${dydis}.txt" \
                    "$strategija" \
                    "1" \
                    "1" |
                    "$program" > "$log"

                nuskaitymas=$(awk '/Failo nuskaitymo laikas:/ {print $(NF-1)}' "$log")
                skaiciavimas=$(awk '/Galutiniu pazymiu skaiciavimo laikas:/ {print $(NF-1)}' "$log")
                rusiavimas=$(awk '/Studentu rusiavimo laikas:/ {print $(NF-1)}' "$log")
                skirstymas=$(awk '/Studentu skirstymo laikas:/ {print $(NF-1)}' "$log")
                irasymas=$(awk '/Rezultatu irasymo i failus laikas:/ {print $(NF-1)}' "$log")

                pries=$(awk '/Apytiksle atmintis pries skirstyma:/ {print $(NF-1)}' "$log")
                po=$(awk '/Apytiksle atmintis po skirstymo:/ {print $(NF-1)}' "$log")
                pokytis=$(awk '/Atminties pokytis:/ {print $(NF-1)}' "$log")

                vargsiukai=$(awk '/Vargsiuku kiekis:/ {print $NF}' "$log")
                kietiakai=$(awk '/Kietiaku kiekis:/ {print $NF}' "$log")

                if [[ -z "$nuskaitymas" || -z "$skaiciavimas" ||
                      -z "$rusiavimas" || -z "$skirstymas" ||
                      -z "$irasymas" || -z "$pries" ||
                      -z "$po" || -z "$pokytis" ||
                      -z "$vargsiukai" || -z "$kietiakai" ]]; then
                    echo "KLAIDA: Nepilni rezultatai. Patikrinkite $log"
                    exit 1
                fi

                if [ "$((vargsiukai + kietiakai))" -ne "$dydis" ]; then
                    echo "KLAIDA: Neteisingas studentu kiekis!"
                    exit 1
                fi

                echo "$dydis,$pavadinimas,$strategija,$bandymas,$nuskaitymas,$skaiciavimas,$rusiavimas,$skirstymas,$irasymas,$pries,$po,$pokytis,$vargsiukai,$kietiakai" >> "$csv"

                atlikta=$((atlikta + 1))

                echo "  Atlikta: $skirstymas sek. | $po MiB"
                echo

            done
        done
    done
done

echo "========================================"
echo "Visi $atlikta bandymai baigti!"
echo "Rezultatai: $csv"
echo "========================================"
