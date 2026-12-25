function p = design_inputs()
%DESIGN_INPUTS Illustrative single-stage axial compressor design inputs.
% All SI units. These are generic demonstration values, not engine data.

p.P01 = 101325;       % Inlet total pressure [Pa]
p.T01 = 288.15;        % Inlet total temperature [K]
p.PR_tt = 1.80;        % Target stage total-to-total pressure ratio [-]
p.eta_tt = 0.88;       % Assumed stage total-to-total efficiency [-]

p.rpm = 12000;         % Shaft rotational speed [rev/min]
p.D_tip = 0.500;       % Annulus tip diameter [m]
p.D_hub = 0.250;       % Annulus hub diameter [m]
p.Vx = 150.0;          % Mean axial velocity [m/s]
p.alpha1_deg = 0.0;    % Rotor inlet absolute flow angle from axial [deg]
p.alpha3_deg = 0.0;    % Desired stator exit absolute flow angle [deg]

p.gamma = 1.4;         % Specific heat ratio [-]
p.R = 287.05;          % Gas constant [J/(kg K)]
p.cp = 1005.0;         % Constant-pressure specific heat [J/(kg K)]

p.rotor_blades = 24;   % Illustrative rotor blade count [-]
p.stator_blades = 30;  % Illustrative stator blade count [-]
p.rotor_chord = 0.040; % Illustrative rotor chord [m]
p.stator_chord = 0.040;% Illustrative stator chord [m]

end
