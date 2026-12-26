# 2. Main Cycle Calculations

The model uses simple perfect-gas relations and constant properties to keep the calculation easy to follow.

## Compressor
For a compressor pressure ratio `PRc`:

\[
T_{t,out,s}=T_{t,in}PR_c^{(\gamma-1)/\gamma}
\]

\[
T_{t,out}=T_{t,in}+\frac{T_{t,out,s}-T_{t,in}}{\eta_c}
\]

Compressor work per kg of air:

\[
w_c=c_{p,a}(T_{t,out}-T_{t,in})
\]

## Combustor
The combustor raises the gas temperature to the selected turbine inlet temperature. A simple fuel-air ratio estimate is:

\[
f=\frac{c_{p,g}T_{t4}-c_{p,a}T_{t3}}
{\eta_b Q_{LHV}-c_{p,g}T_{t4}}
\]

The model applies a fixed combustor total-pressure ratio to represent pressure loss.

## Turbine
The turbine provides the work needed by its compressor group. For required work `w_t` per kg of core air:

\[
T_{t,out}=T_{t,in}-\frac{w_t}{c_{p,g}\eta_m}
\]

Turbine efficiency relates actual and isentropic temperature drop:

\[
\eta_t=\frac{T_{t,in}-T_{t,out}}
{T_{t,in}-T_{t,out,s}}
\]

Then the pressure ratio follows from the isentropic relation:

\[
\frac{P_{t,out}}{P_{t,in}}=
\left(\frac{T_{t,out,s}}{T_{t,in}}\right)^{\gamma_g/(\gamma_g-1)}
\]

## Spool work balance
For the HP spool:

\[
W_{HPT}\eta_m \approx W_{HPC}
\]

For a three-spool IP spool:

\[
W_{IPT}\eta_m \approx W_{IPC}
\]

For the LP spool in this simple turbofan:

\[
W_{LPT}\eta_m \approx W_{LPC}+(1+BPR)W_{fan}
\]

The fan work is multiplied by `1 + BPR` because the fan handles both core and bypass air. The code calculates turbine work per kg of core airflow.

## Important simplification
The model uses a fixed component pressure ratio and efficiency at one operating point. A real engine model also needs component maps, corrected speed, corrected flow, variable geometry where applicable, bleed and cooling flows, shaft dynamics and matching.
