#include <iostream>
#include "calculator.h"

int main() {
    Calculator calc;
    double a = 10.2;
    double b = 4.3;

    std::cout << "Add(" << a << ", " << b << ") = " << calc.Add(a, b) << '\n';
    std::cout << "Sub(" << a << ", " << b << ") = " << calc.Sub(a, b) << '\n';

    return 0;
}