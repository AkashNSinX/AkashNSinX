# Gas Turbine Engine Performance Analysis — Two-Spool & Three-Spool Demo

**Author:** Akash Singh  
**Focus:** NPSS modelling concepts · Gas turbine cycle analysis · Engine performance  
**Model type:** Simple design-point demonstration  
**Status:** Educational model; not a validated engine deck

This project shows, in simple steps, how a turbofan engine performance model is put together. It compares a basic **two-spool** and **three-spool** arrangement.

The aim is to explain the engine stations, compressor and turbine work, spool power balance, fuel flow, thrust and TSFC. The Python model is a small reference calculation to help understand the flow of an NPSS-style model.

> **Important:** The Python script is not NPSS software and its input files are not executable NPSS decks. NPSS is a separate tool with its own syntax, component libraries and installation. This repository documents the model setup and provides an independent simplified calculation for learning and portfolio demonstration.

## Engine layouts

### Two-spool arrangement
- LP spool: fan + LPC driven by LPT
- HP spool: HPC driven by HPT
- Combustor between compressor and turbine sections

### Three-spool arrangement
- LP spool: fan + LPC driven by LPT
- IP spool: IPC driven by IPT
- HP spool: HPC driven by HPT

The three shafts can run at different speeds. Each turbine section supplies the work required by its matching compressor group.

## What is included
- Simple station-by-station thermodynamic calculation
- Compressor temperature and pressure rise
- Combustor fuel-air ratio estimate
- Turbine temperature and pressure drop from spool work balance
- Ideal convergent nozzle estimate
- Net thrust, fuel flow and TSFC
- Two-spool / three-spool comparison CSV

## Run the demo

Python 3.9 or later. No third-party packages are needed.

```bash
python src/compare_models.py
```

Output is written to `results/design_point_comparison.csv`.

## Main files

```text
gas-turbine-performance-analysis/
├── README.md
├── src/
│   ├── engine_cycle.py
│   └── compare_models.py
├── data/
│   └── demo_inputs.json
├── theory/
│   ├── 01_engine_layouts.md
│   ├── 02_cycle_calculations.md
│   └── 03_performance_parameters.md
├── npss/
│   └── npss_model_mapping.md
├── documentation/
│   ├── assumptions_and_limits.md
│   └── model_walkthrough.md
└── results/
```

## Suggested next steps
1. Add a station table and station numbering diagram.
2. Add altitude and Mach sweeps.
3. Add design-point input matching.
4. Add off-design component maps and corrected flow / speed.
5. Build and validate a real NPSS deck in a licensed NPSS environment.
6. Compare model results against a public reference case.

## Confidentiality
All inputs are generic demonstration values. Do not upload any internal engine deck, proprietary component map, restricted performance data, company report or employer-owned model.
