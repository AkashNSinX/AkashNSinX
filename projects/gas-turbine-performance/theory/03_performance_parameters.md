# 3. Engine Performance Parameters

## Net thrust
The simple model calculates gross core and bypass nozzle thrust, then subtracts inlet momentum drag:

\[
F_N=F_{core}+F_{bypass}-\dot m_{air}V_0
\]

The nozzle calculation includes a simple pressure-thrust term for an ideal convergent nozzle.

## Fuel flow
\[
\dot m_f=f\dot m_{core}
\]

where `f` is fuel-air ratio and `mdot_core` is core air mass flow.

## Thrust specific fuel consumption
\[
TSFC=\frac{\dot m_f}{F_N}
\]

The script also reports `kg/(kN·h)` for easier reading:

\[
TSFC_{kg/(kN\,h)}=TSFC_{kg/(N\,s)}\times 3.6\times10^6
\]

## Bypass ratio
\[
BPR=\frac{\dot m_{bypass}}{\dot m_{core}}
\]

## What to compare
When comparing two-spool and three-spool arrangements, keep the same ambient condition, core airflow, bypass ratio, turbine inlet temperature and broad component assumptions. Differences in this demo come from the chosen component pressure-ratio split and resulting work balance. They should not be presented as proof that one architecture is always better.
