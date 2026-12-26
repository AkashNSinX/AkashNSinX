# 1. Two-Spool and Three-Spool Engine Layouts

## What is a spool?
A spool is a rotating group made from a compressor, a turbine and the shaft connecting them. The turbine extracts energy from hot gas and uses it to drive its compressor group.

## Two-spool engine
A simple two-spool turbofan has:

- LP spool: fan / low-pressure compressor driven by the low-pressure turbine.
- HP spool: high-pressure compressor driven by the high-pressure turbine.

The LP and HP shafts are mechanically separate and can rotate at different speeds.

## Three-spool engine
A three-spool arrangement adds an intermediate-pressure compressor and turbine:

- LP spool: fan and LPC, driven by LPT.
- IP spool: IPC, driven by IPT.
- HP spool: HPC, driven by HPT.

Each shaft has its own speed and power balance.

## Why use more than one spool?
Splitting compression into separate groups gives the designer more freedom to choose compressor operating speeds and match the compressor and turbine groups. It can help manage the overall pressure rise and operating range. It also adds mechanical and control complexity.

## Simple component flow
Two-spool:
`Inlet → Fan/LPC → HPC → Combustor → HPT → LPT → Core nozzle`

Three-spool:
`Inlet → Fan/LPC → IPC → HPC → Combustor → HPT → IPT → LPT → Core nozzle`

A turbofan also has a bypass stream that passes around the core and exits through a bypass nozzle. In this demo, the fan compresses both core and bypass flow.
