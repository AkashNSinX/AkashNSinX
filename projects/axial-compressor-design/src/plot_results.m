function plot_results(r, outputDir)
%PLOT_RESULTS Generate velocity triangle and stage parameter plots.
if ~exist(outputDir, 'dir'), mkdir(outputDir); end

% Velocity triangles: absolute and relative tangential components
fig1 = figure('Name','Mean-line velocity triangles','Color','w');
tiledlayout(1,2);
nexttile;
quiver([0 0], [0 0], [r.Vx r.Vx], [r.Vtheta1 r.Vtheta2], 0, 'LineWidth', 1.8);
hold on; plot([0 r.Vx], [0 0], 'k:');
xlabel('Axial velocity V_x [m/s]'); ylabel('Tangential velocity V_\theta [m/s]');
title('Absolute velocity'); legend('Rotor inlet','Rotor exit','Location','best'); grid on; axis equal;
nexttile;
quiver([0 0], [0 0], [r.Vx r.Vx], [r.Wtheta1 r.Wtheta2], 0, 'LineWidth', 1.8);
hold on; plot([0 r.Vx], [0 0], 'k:');
xlabel('Axial velocity W_x [m/s]'); ylabel('Tangential velocity W_\theta [m/s]');
title('Rotor-relative velocity'); legend('Rotor inlet','Rotor exit','Location','best'); grid on; axis equal;
exportgraphics(fig1, fullfile(outputDir,'velocity_triangles.png'), 'Resolution', 180);

fig2 = figure('Name','Stage design parameters','Color','w');
vals = [r.phi, r.psi, r.R_mean];
bar(vals);
set(gca,'XTickLabel',{'Flow coefficient \phi','Work coefficient \psi','Reaction estimate R'});
ylabel('Value [-]'); title('Preliminary mean-line stage parameters'); grid on;
exportgraphics(fig2, fullfile(outputDir,'stage_parameters.png'), 'Resolution', 180);
end
