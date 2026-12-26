"""
Simple two-spool and three-spool turbofan cycle demonstration.

This is an educational reference model, not NPSS input syntax and not a
validated engine performance model. It uses a simple station-by-station
thermodynamic cycle, shaft power balance and ideal convergent nozzles.
All inputs are generic demonstration values.
"""
from dataclasses import dataclass, asdict
from typing import Optional, Dict
import math


@dataclass
class EngineInputs:
    name: str
    core_airflow: float = 20.0       # kg/s
    bypass_ratio: float = 3.0       # bypass mass / core mass
    mach: float = 0.0
    altitude_m: float = 0.0
    fan_pr: float = 1.50
    lpc_pr: float = 2.00
    ipc_pr: Optional[float] = None  # None for two-spool model
    hpc_pr: float = 8.00
    t_turbine_inlet: float = 1450.0 # K
    eta_compressor: float = 0.88
    eta_turbine: float = 0.90
    eta_burner: float = 0.99
    eta_mechanical: float = 0.99
    burner_pressure_ratio: float = 0.95
    lhv: float = 43.0e6             # J/kg
    cp_air: float = 1005.0          # J/(kg K)
    cp_gas: float = 1150.0          # J/(kg K)
    gamma_air: float = 1.40
    gamma_gas: float = 1.33
    gas_constant: float = 287.05    # J/(kg K)


def isa_troposphere(altitude_m: float):
    """Simple ISA troposphere approximation, valid from 0 to 11 km."""
    h = max(0.0, min(float(altitude_m), 11000.0))
    t = 288.15 - 0.0065 * h
    p = 101325.0 * (t / 288.15) ** 5.2558797
    return t, p


def compressor(t_in, p_in, pressure_ratio, eta, cp, gamma):
    """Compressor total-state calculation; returns Tt_out, Pt_out, work/kg."""
    if pressure_ratio <= 1.0:
        raise ValueError("Compressor pressure ratio must be greater than 1.")
    t_is = t_in * pressure_ratio ** ((gamma - 1.0) / gamma)
    t_out = t_in + (t_is - t_in) / eta
    return t_out, p_in * pressure_ratio, cp * (t_out - t_in)


def turbine(t_in, p_in, required_work_per_kg_air, eta_t, eta_mech,
            cp_gas, gamma_gas):
    """Expand gas to provide the specified shaft work per kg core air."""
    delta_t = required_work_per_kg_air / (cp_gas * eta_mech)
    t_out = t_in - delta_t
    if t_out <= 0 or t_out >= t_in:
        raise ValueError("Turbine work request is not physically possible.")
    t_out_is = t_in - (t_in - t_out) / eta_t
    if t_out_is <= 0:
        raise ValueError("Turbine isentropic outlet temperature is non-positive.")
    p_out = p_in * (t_out_is / t_in) ** (gamma_gas / (gamma_gas - 1.0))
    return t_out, p_out


def convergent_nozzle(thrust_mass_flow, t_total, p_total, p_ambient,
                      cp, gamma, gas_constant):
    """
    Ideal convergent nozzle.
    Returns exit velocity, exit pressure, exit temperature, exit area,
    and gross thrust including pressure thrust.
    """
    if p_total <= p_ambient:
        return 0.0, p_ambient, t_total, 0.0, 0.0

    critical_ratio = (2.0 / (gamma + 1.0)) ** (gamma / (gamma - 1.0))
    p_ratio = p_ambient / p_total

    if p_ratio <= critical_ratio:
        # Choked at Mach 1 at the nozzle throat/exit.
        t_exit = t_total * 2.0 / (gamma + 1.0)
        p_exit = p_total * critical_ratio
        velocity = math.sqrt(gamma * gas_constant * t_exit)
    else:
        # Unchoked, ideally expanded to ambient pressure.
        p_exit = p_ambient
        t_exit = t_total * p_ratio ** ((gamma - 1.0) / gamma)
        velocity = math.sqrt(max(0.0, 2.0 * cp * (t_total - t_exit)))

    rho_exit = p_exit / (gas_constant * t_exit)
    area = thrust_mass_flow / (rho_exit * velocity) if velocity > 0 else 0.0
    gross_thrust = thrust_mass_flow * velocity + (p_exit - p_ambient) * area
    return velocity, p_exit, t_exit, area, gross_thrust


def run_engine(inp: EngineInputs) -> Dict[str, float]:
    """Run one generic turbofan cycle and return station and performance data."""
    t_amb, p_amb = isa_troposphere(inp.altitude_m)
    ga, gg = inp.gamma_air, inp.gamma_gas
    cp_a, cp_g, R = inp.cp_air, inp.cp_gas, inp.gas_constant
    a_amb = math.sqrt(ga * R * t_amb)
    flight_velocity = inp.mach * a_amb

    # Inlet: simple ideal ram total conditions; inlet pressure loss is omitted.
    t02 = t_amb * (1.0 + 0.5 * (ga - 1.0) * inp.mach**2)
    p02 = p_amb * (1.0 + 0.5 * (ga - 1.0) * inp.mach**2) ** (ga / (ga - 1.0))

    # Fan acts on core + bypass flow. LPC and IPC act on core flow only.
    t013, p013, w_fan = compressor(t02, p02, inp.fan_pr,
                                    inp.eta_compressor, cp_a, ga)
    t025, p025, w_lpc = compressor(t013, p013, inp.lpc_pr,
                                    inp.eta_compressor, cp_a, ga)

    w_ipc = 0.0
    t026, p026 = t025, p025
    if inp.ipc_pr is not None:
        t026, p026, w_ipc = compressor(t025, p025, inp.ipc_pr,
                                       inp.eta_compressor, cp_a, ga)

    t03, p03, w_hpc = compressor(t026, p026, inp.hpc_pr,
                                  inp.eta_compressor, cp_a, ga)

    # Burner: specified turbine inlet temperature; simple pressure loss and
    # fuel/energy balance with constant cp values.
    p04 = p03 * inp.burner_pressure_ratio
    t04 = inp.t_turbine_inlet
    fuel_air_ratio = (cp_g * t04 - cp_a * t03) / (
        inp.eta_burner * inp.lhv - cp_g * t04
    )
    if fuel_air_ratio <= 0:
        raise ValueError("Fuel-air ratio is non-positive. Review burner inputs.")

    # HP turbine drives the HP compressor.
    t045, p045 = turbine(t04, p04, w_hpc, inp.eta_turbine,
                          inp.eta_mechanical, cp_g, gg)

    # Three-spool engine has an IP turbine to drive the IP compressor.
    t046, p046 = t045, p045
    if inp.ipc_pr is not None:
        t046, p046 = turbine(t045, p045, w_ipc, inp.eta_turbine,
                              inp.eta_mechanical, cp_g, gg)

    # LP turbine drives the fan (core + bypass flow) and the LPC.
    lp_spool_work_per_kg_core = (1.0 + inp.bypass_ratio) * w_fan + w_lpc
    t05, p05 = turbine(t046, p046, lp_spool_work_per_kg_core,
                        inp.eta_turbine, inp.eta_mechanical, cp_g, gg)

    # Core nozzle mass includes fuel; bypass nozzle carries bypass air only.
    mdot_core_gas = inp.core_airflow * (1.0 + fuel_air_ratio)
    mdot_bypass = inp.core_airflow * inp.bypass_ratio

    v_core, p_core_exit, t_core_exit, a_core, f_core_gross = convergent_nozzle(
        mdot_core_gas, t05, p05, p_amb, cp_g, gg, R
    )
    v_bypass, p_bypass_exit, t_bypass_exit, a_bypass, f_bypass_gross = convergent_nozzle(
        mdot_bypass, t013, p013, p_amb, cp_a, ga, R
    )

    gross_thrust = f_core_gross + f_bypass_gross
    ram_drag = (inp.core_airflow + mdot_bypass) * flight_velocity
    net_thrust = gross_thrust - ram_drag
    fuel_flow = inp.core_airflow * fuel_air_ratio
    tsfc = fuel_flow / net_thrust if net_thrust > 0 else float("nan")

    return {
        "engine": inp.name,
        "spool_count": 3 if inp.ipc_pr is not None else 2,
        "altitude_m": inp.altitude_m,
        "mach": inp.mach,
        "ambient_pressure_Pa": p_amb,
        "ambient_temperature_K": t_amb,
        "core_airflow_kg_s": inp.core_airflow,
        "bypass_ratio": inp.bypass_ratio,
        "fan_exit_Tt_K": t013,
        "fan_exit_Pt_Pa": p013,
        "HPC_exit_Tt_K": t03,
        "HPC_exit_Pt_Pa": p03,
        "burner_exit_Tt_K": t04,
        "burner_exit_Pt_Pa": p04,
        "HPT_exit_Tt_K": t045,
        "HPT_exit_Pt_Pa": p045,
        "IPT_exit_Tt_K": t046,
        "IPT_exit_Pt_Pa": p046,
        "LPT_exit_Tt_K": t05,
        "LPT_exit_Pt_Pa": p05,
        "fuel_air_ratio": fuel_air_ratio,
        "fuel_flow_kg_s": fuel_flow,
        "core_nozzle_velocity_m_s": v_core,
        "bypass_nozzle_velocity_m_s": v_bypass,
        "gross_thrust_N": gross_thrust,
        "ram_drag_N": ram_drag,
        "net_thrust_N": net_thrust,
        "TSFC_kg_N_s": tsfc,
        "TSFC_kg_kN_h": tsfc * 3.6e6 if math.isfinite(tsfc) else float("nan"),
        "fan_work_kJ_kg_core": w_fan / 1000.0,
        "LPC_work_kJ_kg_core": w_lpc / 1000.0,
        "IPC_work_kJ_kg_core": w_ipc / 1000.0,
        "HPC_work_kJ_kg_core": w_hpc / 1000.0,
        "LP_turbine_work_kJ_kg_core": lp_spool_work_per_kg_core / 1000.0,
        "core_nozzle_exit_pressure_Pa": p_core_exit,
        "bypass_nozzle_exit_pressure_Pa": p_bypass_exit,
        "core_nozzle_exit_area_m2": a_core,
        "bypass_nozzle_exit_area_m2": a_bypass,
    }
