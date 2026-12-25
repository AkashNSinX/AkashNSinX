# Assumptions and Limitations

## Included assumptions
- Perfect gas with constant `cp`, `R` and `gamma`.
- One-dimensional mean-line representation.
- Arithmetic mean radius used for blade speed.
- Constant mean axial velocity through the stage.
- Specified total-to-total pressure ratio and assumed stage total-to-total efficiency.
- Euler work applied at mean radius.
- Zero inlet pre-whirl in the default demonstration case.
- Idealized stator exit angle specified by the user.
- Uniform inlet total conditions across the annulus.
- Approximate mass flow based on inlet total-condition density.

## Not included
- Radial equilibrium and spanwise distributions.
- Rotor/stator loss correlations.
- Incidence and deviation correlations.
- Profile, secondary, endwall and tip-clearance losses.
- Blade thickness, camber, stacking, twist and 3D blade geometry.
- Choking, stall, surge and operating-range prediction.
- Stage matching to adjacent stages or downstream components.
- Heat transfer, cooling, leakage and real-gas effects.
- Structural, vibration, fatigue or aeroelastic substantiation.
- CFD validation or experimental validation.

## Engineering caution
A target pressure ratio and an assumed efficiency do not establish that the selected geometry can deliver that performance. Treat all outputs as preliminary calculation results. Do not use them for manufacturing, safety-critical decisions or engine certification.
