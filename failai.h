#ifndef FAILAI_H
#define FAILAI_H

#include "studentas.h"
#include <vector>
#include <string>

void nuskaitytiFaila(std::vector<Studentas>& studentai,
                     std::string failoPavadinimas);

void generuotiFaila(int studentuKiekis);

#endif