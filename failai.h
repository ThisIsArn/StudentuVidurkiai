#ifndef FAILAI_H
#define FAILAI_H

#include "studentas.h"
#include <vector>
#include <list>
#include <string>

void nuskaitytiFaila(std::vector<Studentas>& studentai,
                    std::string failoPavadinimas);

void nuskaitytiFaila(std::list<Studentas>& studentai,
                    std::string failoPavadinimas);

void generuotiFaila(int studentuKiekis);

void isvestiFaila(const std::vector<Studentas>& studentai,
                 std::string failoPavadinimas);

void isvestiFaila(const std::list<Studentas>& studentai,
                 std::string failoPavadinimas);

#endif