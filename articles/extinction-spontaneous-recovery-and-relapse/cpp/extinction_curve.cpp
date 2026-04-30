#include <iostream>
#include <cmath>

// Toy extinction curve.
// Educational only.
// Compile with: g++ cpp/extinction_curve.cpp -o outputs/extinction_curve

int main() {
    double initial_behavior = 1.0;
    double lambda = 0.08;

    for (int t = 0; t <= 40; ++t) {
        double behavior = initial_behavior * std::exp(-lambda * t);
        std::cout << t << "," << behavior << "\n";
    }

    return 0;
}
