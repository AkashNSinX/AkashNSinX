# Calculation Methodology

1. Validate required inputs and basic physical ranges.
2. Derive hub, tip and mean radii from diameters.
3. Calculate annulus area, shaft angular speed and mean blade speed.
4. Use the specified pressure ratio to calculate isentropic outlet total temperature.
5. Apply the assumed total-to-total efficiency to estimate actual total-temperature rise.
6. Calculate stage specific work using constant `cp`.
7. Apply Euler's equation to estimate rotor-exit tangential velocity.
8. Calculate rotor inlet/exit absolute and relative velocity triangles.
9. Specify idealized stator exit angle.
10. Calculate flow coefficient, work coefficient, simplified reaction estimate and approximate mass flow.
11. Export summary and velocity-triangle CSV files; create plots.

The output should be reviewed using the stated assumptions and limitations. A physically plausible scalar result does not replace blade-row aerodynamic validation.
