# Validation Plan

Before treating this as a more mature engineering tool:

1. Independently hand-calculate a test case for geometry, blade speed, temperature rise and Euler work.
2. Check limiting cases: zero pre-whirl, zero target work (PR approaching one), and changes in speed.
3. Confirm unit consistency and angle conventions.
4. Compare thermodynamic calculations against an independently implemented calculation or a trusted textbook example.
5. Improve mass-flow estimation using inlet static conditions derived from Mach number.
6. Introduce documented loss, incidence and deviation correlations and compare trends against published reference cases.
7. Add spanwise radial equilibrium and verify radial distributions.
8. Compare against an openly documented CFD or experimental reference case, stating differences and uncertainty.

Do not describe the model as validated until these checks have actually been performed and documented.
