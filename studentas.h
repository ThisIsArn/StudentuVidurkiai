#ifndef STUDENTAS_H
#define STUDENTAS_H

#include <string>
#include <vector>

struct Studentas {
    std::string vardas;
    std::string pavarde;
    std::vector<int> namuDarbai;
    int egzaminas;
};

double skaiciuotiVidurki(const Studentas& studentas);
double skaiciuotiMediana(const Studentas& studentas);
double skaiciuotiGalutini(double rezultatas, int egzaminas);

#endif