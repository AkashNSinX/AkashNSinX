# Model Walkthrough

## 1. Flight condition
The demo calculates ambient pressure and temperature from a simple ISA troposphere relation, then calculates inlet total conditions from flight Mach number.

## 2. Fan and compressors
The fan compresses both core and bypass air. The LPC, optional IPC and HPC compress the core stream. Each compressor uses its pressure ratio and isentropic efficiency to estimate outlet total temperature and work.

## 3. Burner
The burner raises the core flow to the selected turbine inlet temperature. Fuel-air ratio comes from a simple energy balance. A fixed pressure loss is applied.

## 4. Turbines and shafts
The HPT drives the HPC. In the three-spool case, the IPT drives the IPC. The LPT drives the LPC and fan. The code calculates turbine temperature and pressure drops from the required shaft work.

## 5. Nozzles and thrust
Core and bypass streams expand through ideal convergent nozzles. Gross thrust includes momentum and pressure terms. Inlet ram drag is subtracted to obtain net thrust.

## 6. Results
The script prints thrust, fuel flow, TSFC and key station values. It writes a comparison CSV so results can be reviewed in Excel.

## Review before sharing
Check the signs, units, station naming and assumptions. Compare selected calculations with independent hand calculations. This is a teaching model, not a validated engine prediction.
