function tri = velocity_triangles(r)
%VELOCITY_TRIANGLES Return a compact table of mean-line velocity components.
% Components: axial, tangential, absolute speed, relative speed and angles.
% Angles are measured from the axial direction.

station = ["Rotor inlet"; "Rotor exit"; "Stator exit"];
Vx = [r.Vx; r.Vx; r.Vx];
Vtheta = [r.Vtheta1; r.Vtheta2; r.Vtheta3];
Vabs = [r.V1; r.V2; r.V3];
alpha = [r.alpha1_deg; r.alpha2_deg; r.alpha3_deg];
Wtheta = [r.Wtheta1; r.Wtheta2; NaN];
Wrel = [r.W1; r.W2; NaN];
beta = [r.beta1_deg; r.beta2_deg; NaN];

tri = table(station, Vx, Vtheta, Vabs, alpha, Wtheta, Wrel, beta, ...
    'VariableNames', {'Station','Vx_m_s','Vtheta_m_s','Vabs_m_s', ...
    'Alpha_deg','Wtheta_m_s','Wrel_m_s','Beta_deg'});
end
