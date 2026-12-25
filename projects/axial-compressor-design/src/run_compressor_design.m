function results = run_compressor_design()
%RUN_COMPRESSOR_DESIGN Run the preliminary single-stage mean-line model.
% Run from repository root:
%   addpath('src'); results = run_compressor_design();

repoRoot = fileparts(fileparts(mfilename('fullpath')));
addpath(fullfile(repoRoot, 'data'));

p = design_inputs();
results = compressor_stage(p);

fprintf('\nSINGLE-STAGE AXIAL COMPRESSOR — PRELIMINARY MEAN-LINE RESULTS\n');
fprintf('-----------------------------------------------------------\n');
fprintf('Target total pressure ratio : %.3f\n', results.PR_tt);
fprintf('Outlet total temperature    : %.2f K\n', results.T03);
fprintf('Specific stage work         : %.2f kJ/kg\n', results.delta_h/1000);
fprintf('Mean blade speed             : %.2f m/s\n', results.U);
fprintf('Rotor exit absolute angle    : %.2f deg from axial\n', results.alpha2_deg);
fprintf('Rotor inlet relative angle   : %.2f deg from axial\n', results.beta1_deg);
fprintf('Rotor exit relative angle    : %.2f deg from axial\n', results.beta2_deg);
fprintf('Flow coefficient             : %.3f\n', results.phi);
fprintf('Work coefficient             : %.3f\n', results.psi);
fprintf('Estimated mass flow          : %.3f kg/s\n', results.mdot);
fprintf('Mean-line degree of reaction : %.3f\n', results.R_mean);
fprintf('-----------------------------------------------------------\n');
fprintf('NOTE: Preliminary model only. Review assumptions and limitations.\n\n');

export_results(results, fullfile(repoRoot, 'results'));
plot_results(results, fullfile(repoRoot, 'figures'));

end
