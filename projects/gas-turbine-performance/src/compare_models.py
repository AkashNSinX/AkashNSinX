"""Run and compare generic two-spool and three-spool turbofan demonstrations."""
from dataclasses import asdict
import csv
from pathlib import Path
from engine_cycle import EngineInputs, run_engine


def main():
    root = Path(__file__).resolve().parents[1]
    # Same broad operating assumptions; component pressure ratios differ to
    # represent a simple two-spool and three-spool arrangement.
    two_spool = EngineInputs(
        name="Two-spool demo",
        fan_pr=1.50, lpc_pr=2.00, ipc_pr=None, hpc_pr=8.00,
        bypass_ratio=3.0, t_turbine_inlet=1450.0
    )
    three_spool = EngineInputs(
        name="Three-spool demo",
        fan_pr=1.50, lpc_pr=2.00, ipc_pr=2.50, hpc_pr=4.00,
        bypass_ratio=3.0, t_turbine_inlet=1450.0
    )

    results = [run_engine(two_spool), run_engine(three_spool)]
    out = root / "results"
    out.mkdir(exist_ok=True)
    csv_path = out / "design_point_comparison.csv"
    with csv_path.open("w", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=list(results[0].keys()))
        writer.writeheader()
        writer.writerows(results)

    print("\nGAS TURBINE PERFORMANCE — SIMPLE DEMO")
    print("-" * 72)
    for r in results:
        print(f"\n{r['engine']} ({r['spool_count']} spools)")
        print(f"  Net thrust : {r['net_thrust_N']/1000:.2f} kN")
        print(f"  Fuel flow  : {r['fuel_flow_kg_s']:.4f} kg/s")
        print(f"  TSFC       : {r['TSFC_kg_kN_h']:.2f} kg/(kN h)")
        print(f"  Burner Tt4 : {r['burner_exit_Tt_K']:.1f} K")
        print(f"  LPT exit Pt: {r['LPT_exit_Pt_Pa']/1000:.1f} kPa")
    print(f"\nCSV written to: {csv_path}")
    print("\nNote: illustrative model only; not NPSS and not a validated engine model.")


if __name__ == "__main__":
    main()
