# NPSS Model Mapping — Conceptual Guide

This page maps the simple demonstration to the kind of component-based structure used in an NPSS engine model.

**This is not an executable NPSS deck.** NPSS syntax, object names, component libraries and solver setup depend on the installed NPSS version and the model framework available to the user. Use the documentation and examples supplied with the licensed installation to create the actual deck.

## Suggested component flow

### Two-spool
- Inlet / flight condition
- Fan
- LPC / booster
- HPC
- Burner
- HPT
- LPT
- Core nozzle
- Bypass nozzle
- LP and HP shaft objects / power balances

### Three-spool
- Inlet / flight condition
- Fan
- LPC
- IPC
- HPC
- Burner
- HPT
- IPT
- LPT
- Core nozzle
- Bypass nozzle
- LP, IP and HP shaft objects / power balances

## Typical modelling sequence
1. Set flight condition: altitude and Mach number.
2. Set design-point mass flow and bypass ratio.
3. Define component pressure ratios and efficiencies.
4. Set burner exit temperature and pressure loss.
5. Connect component stations in the correct flow order.
6. Connect each turbine to its matching compressor shaft.
7. Set shaft power balance and mechanical efficiency.
8. Add nozzle components and calculate thrust.
9. Set design-point matching variables and solver targets.
10. Check station properties, shaft power residuals and mass/energy balance.

## What to include in a real NPSS project
- NPSS version and model framework used
- Source of component maps and their permitted use
- Input deck and run instructions, if shareable
- Design-point convergence summary
- Station table
- Shaft power balance table
- Off-design operating points
- Model assumptions and validation evidence

Do not place proprietary engine maps, employer model files or confidential programme data in this public repository.
