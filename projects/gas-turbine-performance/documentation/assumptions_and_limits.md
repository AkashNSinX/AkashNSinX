# Assumptions and Model Limits

## Included
- Simple ISA troposphere approximation from sea level to 11 km.
- Perfect-gas total-state calculations.
- Constant cp, gamma and gas constant.
- Fixed component pressure ratios and efficiencies.
- Fixed turbine inlet temperature.
- Simple combustor fuel/energy balance and pressure loss.
- Mechanical efficiency in spool work balance.
- Ideal convergent nozzle with choked / unchoked calculation.
- Separate core and bypass nozzle thrust.
- Design-point demonstration only.

## Not included
- NPSS executable model or NPSS component maps.
- Real compressor and turbine maps.
- Corrected speed / corrected flow matching.
- Variable stator vanes, bleed and cooling flows.
- Detailed inlet pressure recovery.
- Afterburner, mixer, augmentor or installation effects.
- Transient spool dynamics and control schedules.
- Detailed nozzle geometry or convergent-divergent nozzle.
- Real-gas properties and variable specific heats.
- Calibration against a real engine or test data.

## How to describe the work
Use wording such as "simple cycle demonstration", "generic input assumptions" and "NPSS modelling concepts". Do not call it an NPSS model unless it has actually been built and run in NPSS.

The current script does not calculate shaft RPM or perform map-based spool-speed matching. It balances required shaft work only.
