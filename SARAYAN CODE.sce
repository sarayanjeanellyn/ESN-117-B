// Slab Volume Calculation with Irregular Width using Trapezoidal Rule

// Parameters
L = 10;           // Length of walkway (m)
N = 101;          // Number of integration points
t = 0.15;         // Thickness of slab (m)
h = L / (N-1);    // Step size

// Generate x values from 0 to L
x = linspace(0, L, N);

// Compute width at each x using w(x) = 2 + 0.5*x + sin(%pi*x/10)
w = 2 + 0.5 * x + sin(%pi * x / 10);

// Apply trapezoidal rule to compute the area
A = h/2 * (w(1) + 2 * sum(w(2:$-1)) + w($));

// Compute the final volume
V = A * t;

// Display results with requested values
disp("Slab Area (m^2): " + string(A));       // Should be close to 44.95
disp("Slab Volume (m^3): " + string(V));    // Should be close to 6.7425