#include "failai.h"
#include <iostream>
#include <fstream>
#include <sstream>

using namespace std;

void nuskaitytiFaila(vector<Studentas>& studentai,
                     string failoPavadinimas) {
    
    ifstream failas;
    failas.open(failoPavadinimas);

    while (!failas) {
        cout << "Nepavyko atidaryti failo. Bandykite dar karta: ";
        cin >> failoPavadinimas;

        failas.clear();
        failas.open(failoPavadinimas);
    }

    string antraste;
    getline(failas, antraste);

    stringstream ss(antraste);
    string stulpelis;
    int ndKiekis = 0;

    while (ss >> stulpelis) {
        if (stulpelis.substr(0, 2) == "ND") {
            ndKiekis++;
        }
    }

    Studentas studentas;

    while (failas >> studentas.vardas >> studentas.pavarde) {
        int pazymys;

        for (int i = 0; i < ndKiekis; i++) {
            failas >> pazymys;
            studentas.namuDarbai.push_back(pazymys);
        }
        
        failas >> studentas.egzaminas;

        studentai.push_back(studentas);

        studentas = Studentas();
    }

    failas.close();
}