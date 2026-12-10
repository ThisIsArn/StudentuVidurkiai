#ifndef STUDENTAS_H
#define STUDENTAS_H

#include <string>
#include <vector>

struct Studentas {
    std::string vardas;
    std::string pavarde;
    std::vector<int> namuDarbai;
    int egzaminas;
    double galutinisVid = 0.0;
    double galutinisMed = 0.0;
};

double skaiciuotiVidurki(const Studentas& studentas);
double skaiciuotiMediana(const Studentas& studentas);
double skaiciuotiGalutini(double rezultatas, int egzaminas);

#endif