% Basic smoke tests for the preliminary compressor model.
% Run from repository root in MATLAB:
%   addpath('src'); addpath('data'); run('tests/test_basic_physics.m');

p = design_inputs();
r = compressor_stage(p);

assert(r.U > 0, 'Blade speed should be positive.');
assert(r.area > 0, 'Annulus area should be positive.');
assert(r.T03 > r.T01, 'Compressor outlet total temperature should exceed inlet for PR > 1.');
assert(abs(r.delta_h - r.U*(r.Vtheta2-r.Vtheta1)) < 1e-8, ...
    'Euler work relation is not satisfied.');
assert(r.P03 > r.P01, 'Outlet total pressure should exceed inlet for PR > 1.');

fprintf('Basic smoke tests passed. These checks are not engineering validation.\n');
