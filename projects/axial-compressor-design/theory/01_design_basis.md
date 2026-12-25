# 1. Design Basis and Scope

## Objective
Estimate the mean-line aerodynamic quantities for one axial-compressor stage comprising one rotor and one stator.

## Station numbering
- Station 01: rotor inlet, total conditions
- Station 2: rotor exit / stator inlet
- Station 03: stator exit, total conditions

The code uses the simplified labels `1`, `2`, and `3` for velocity-triangle stations. Total pressure and temperature are denoted `P0` and `T0`.

## Design inputs
The demonstration input file specifies inlet total pressure and temperature, target stage total-pressure ratio, assumed total-to-total efficiency, shaft speed, hub/tip diameters, mean axial velocity, gas properties and inlet/exit flow angles.

## Design philosophy
The model is deliberately transparent: a user can trace every calculated quantity back to an equation. It is not a blade-row design code. The pressure ratio and efficiency determine a required total-temperature rise; Euler work then determines the mean-line rotor-exit whirl for the selected blade speed.

## Sign convention
Positive tangential velocity is in the direction of rotor rotation. Flow angles are measured from the positive axial direction. The relative tangential component is `W_theta = V_theta - U`.
