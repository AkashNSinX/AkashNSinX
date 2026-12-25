function r = compressor_stage(p)
%COMPRESSOR_STAGE Preliminary single-stage axial compressor mean-line model.
% Sign convention: positive tangential velocity is in the direction of rotor
% rotation. Angles are measured from the positive axial direction.
%
% Assumptions: constant cp and gamma; constant mean axial velocity; uniform
% mean-line properties; zero inlet pre-whirl by default; Euler work applied
% at mean radius; target total pressure ratio and assumed total-to-total
% efficiency prescribe the temperature rise; idealized stator exit swirl.

required = {'P01','T01','PR_tt','eta_tt','rpm','D_tip','D_hub','Vx', ...
            'alpha1_deg','alpha3_deg','gamma','R','cp','rotor_blades', ...
            'stator_blades','rotor_chord','stator_chord'};
for k = 1:numel(required)
    if ~isfield(p, required{k})
        error('Missing required input field: %s', required{k});
    end
end
if p.P01 <= 0 || p.T01 <= 0 || p.PR_tt <= 1 || p.eta_tt <= 0 || ...
        p.eta_tt > 1 || p.rpm <= 0 || p.D_tip <= p.D_hub || ...
        p.D_hub < 0 || p.Vx <= 0 || p.cp <= 0 || p.gamma <= 1
    error('Invalid input: check pressure, temperature, PR, efficiency, geometry and gas properties.');
end

% Annulus geometry and blade speed
rTip = p.D_tip/2;
rHub = p.D_hub/2;
rMean = (rTip + rHub)/2;          % arithmetic mean radius
A = pi*(rTip^2 - rHub^2);
omega = 2*pi*p.rpm/60;
U = omega*rMean;

% Thermodynamic stage calculation
tau_is = p.PR_tt^((p.gamma-1)/p.gamma);
T03s = p.T01*tau_is;
deltaT0 = (T03s - p.T01)/p.eta_tt;
T03 = p.T01 + deltaT0;
delta_h = p.cp*deltaT0;
P03 = p.P01*p.PR_tt;

% Rotor inlet absolute velocity
alpha1 = deg2rad(p.alpha1_deg);
Vtheta1 = p.Vx*tan(alpha1);
V1 = hypot(p.Vx, Vtheta1);
Wtheta1 = Vtheta1 - U;
W1 = hypot(p.Vx, Wtheta1);
beta1 = atan2(Wtheta1, p.Vx);

% Euler equation: delta_h = U*(Vtheta2 - Vtheta1)
Vtheta2 = Vtheta1 + delta_h/U;
V2 = hypot(p.Vx, Vtheta2);
alpha2 = atan2(Vtheta2, p.Vx);
Wtheta2 = Vtheta2 - U;
W2 = hypot(p.Vx, Wtheta2);
beta2 = atan2(Wtheta2, p.Vx);

% Idealized stator exit direction. This sets the requested exit swirl;
% it does not model the real stator losses or deviation.
alpha3 = deg2rad(p.alpha3_deg);
Vtheta3 = p.Vx*tan(alpha3);
V3 = hypot(p.Vx, Vtheta3);

% Dimensionless design parameters
phi = p.Vx/U;
psi = delta_h/(U^2);
Rmean = 0.5 - (Vtheta1 + Vtheta2)/(2*U); % common mean-line reaction form
% The expression above is the constant-axial-velocity, repeating-stage
% reaction estimate under the adopted velocity-triangle convention.

% Approximate inlet density from total conditions, treating inlet velocity
% correction as small for this preliminary annulus-flow estimate.
rho01 = p.P01/(p.R*p.T01);
mdot = rho01*A*p.Vx;

% Results structure
r.P01 = p.P01; r.P03 = P03; r.T01 = p.T01; r.T03 = T03;
r.PR_tt = p.PR_tt; r.eta_tt = p.eta_tt; r.deltaT0 = deltaT0;
r.delta_h = delta_h; r.rTip = rTip; r.rHub = rHub; r.rMean = rMean;
r.area = A; r.omega = omega; r.U = U; r.Vx = p.Vx; r.mdot = mdot;
r.Vtheta1 = Vtheta1; r.Vtheta2 = Vtheta2; r.Vtheta3 = Vtheta3;
r.V1 = V1; r.V2 = V2; r.V3 = V3; r.W1 = W1; r.W2 = W2;
r.Wtheta1 = Wtheta1; r.Wtheta2 = Wtheta2;
r.alpha1_deg = rad2deg(alpha1); r.alpha2_deg = rad2deg(alpha2);
r.alpha3_deg = rad2deg(alpha3); r.beta1_deg = rad2deg(beta1);
r.beta2_deg = rad2deg(beta2);
r.phi = phi; r.psi = psi; r.R_mean = Rmean;
r.rotor_blades = p.rotor_blades; r.stator_blades = p.stator_blades;
r.rotor_chord = p.rotor_chord; r.stator_chord = p.stator_chord;

% Diagnostic flags; these are prompts for engineering review, not pass/fail
r.flags = {};
if abs(r.beta2_deg-r.beta1_deg) > 35
    r.flags{end+1} = 'Large rotor relative-flow turning: assess diffusion and loss.';
end
if r.psi > 0.5
    r.flags{end+1} = 'High work coefficient for a preliminary single-stage design: review loading.';
end
if r.R_mean < 0 || r.R_mean > 1
    r.flags{end+1} = 'Mean-line reaction estimate is outside 0-1: review velocity triangles/sign convention.';
end
if isempty(r.flags)
    r.flags = {'No simple diagnostic flag raised; this is not design validation.'};
end

end
