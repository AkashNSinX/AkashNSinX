function export_results(r, outputDir)
%EXPORT_RESULTS Export scalar summary and velocity-triangle table to CSV.
if ~exist(outputDir, 'dir'), mkdir(outputDir); end

names = ["P01_Pa";"P03_Pa";"T01_K";"T03_K";"PR_total_total"; ...
    "eta_total_total";"deltaT0_K";"specific_work_J_kg";"tip_radius_m"; ...
    "hub_radius_m";"mean_radius_m";"annulus_area_m2";"mean_blade_speed_m_s"; ...
    "axial_velocity_m_s";"mass_flow_estimate_kg_s";"flow_coefficient"; ...
    "work_coefficient";"mean_reaction_estimate";"alpha2_deg";"beta1_deg";"beta2_deg"];
values = [r.P01;r.P03;r.T01;r.T03;r.PR_tt;r.eta_tt;r.deltaT0;r.delta_h; ...
    r.rTip;r.rHub;r.rMean;r.area;r.U;r.Vx;r.mdot;r.phi;r.psi;r.R_mean; ...
    r.alpha2_deg;r.beta1_deg;r.beta2_deg];

summary = table(names, values, 'VariableNames', {'Parameter','Value'});
writetable(summary, fullfile(outputDir, 'stage_summary.csv'));
tri = velocity_triangles(r);
writetable(tri, fullfile(outputDir, 'velocity_triangles.csv'));

fid = fopen(fullfile(outputDir, 'diagnostic_notes.txt'), 'w');
fprintf(fid, 'Preliminary model diagnostics — not a design approval.\n');
for k = 1:numel(r.flags)
    fprintf(fid, '- %s\n', r.flags{k});
end
fclose(fid);
end
