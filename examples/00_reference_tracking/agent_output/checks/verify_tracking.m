cd(fileparts(mfilename('fullpath')));
here = pwd;
run(fullfile('..', 'deriv_tracking.m'));                % fills the workspace with the derivation
cd(here);
addpath(fullfile(here, '..'));                          % u_fun.m lives in the top folder

%% Independent chain rule along the real dynamics
% dE/dt = sum over (dE/dq * dq/dt), q = states and reference signals
q    = [X1 X2 X3 R Rdot Rddot];
qdot = @(uu) [X1^2 + X2, X3, uu, Rdot, Rddot, Rdddot];
ddt  = @(E, uu) jacobian(E, q) * qdot(uu).';

z1s = X1 - R;
z2s = phi2_simp - X2;
z3s = phi3_simp - X3;

%% Check T3: rearrangement (already asserted in derivation)
fprintf('T3 rearrangement: assert passed in deriv_tracking.m\n');

%% Check T4a: phi2, first bracket z1*TERM1 = -k1*z1^2
term1_chk = X1^2 + phi2_simp - Rdot;
r1 = simplify(z1s*term1_chk + k1*z1s^2);
fprintf('T4 phi2 bracket: residual = %s\n', char(r1));
assert(isequal(r1, sym(0)));

%% Check T5: phi2_dot and phi3_dot from derivation vs chain rule
phi2_dot_sym = subs(phi2_dot_e, t_syms, p_syms);
phi3_dot_sym = subs(phi3_dot_e, t_syms, p_syms);
r2 = simplify(phi2_dot_sym - ddt(phi2_simp, sym(0)));
r3 = simplify(phi3_dot_sym - ddt(phi3_simp, sym(0)));
fprintf('T5 phi2_dot vs chain rule: residual = %s\n', char(r2));
fprintf('T5 phi3_dot vs chain rule: residual = %s\n', char(r3));
assert(isequal(r2, sym(0)) && isequal(r3, sym(0)));
assert(~has(phi3_dot_sym, u), 'phi3_dot must not contain u');

%% Check T4b: phi3, second bracket z2*TERM2 = -k2*z2^2 (TERM2 = phi2_dot - phi3 - z1)
term2_chk = ddt(phi2_simp, sym(0)) - phi3_simp - z1s;
r4 = simplify(z2s*term2_chk + k2*z2s^2);
fprintf('T4 phi3 bracket: residual = %s\n', char(r4));
assert(isequal(r4, sym(0)));

%% Check T7: full closed loop with derived u
Vs    = z1s^2/2 + z2s^2/2 + z3s^2/2;
Vdots = ddt(Vs, u_simp);
r5 = simplify(Vdots - (-k1*z1s^2 - k2*z2s^2 - k3*z3s^2));
fprintf('T7 closed loop Vdot + k1 z1^2 + k2 z2^2 + k3 z3^2 = %s\n', char(r5));
assert(isequal(r5, sym(0)));

%% Check: simplified vs unsimplified u, and Simulink function vs symbolic
r6 = simplify(u_simp - u_sym);
fprintf('u_simp - u_sym = %s\n', char(r6));
assert(isequal(r6, sym(0)));
rng(42);
vals = 0.5 + 1.5*rand(1, 10);
u_num_fun = u_fun(vals(1), vals(2), vals(3), vals(4), vals(5), vals(6), vals(7), vals(8), vals(9), vals(10));
u_num_sym = double(subs(u_simp, [X1 X2 X3 R Rdot Rddot Rdddot k1 k2 k3], vals));
fprintf('u_fun vs u_simp at random point: rel diff = %.3e\n', abs(u_num_fun - u_num_sym)/abs(u_num_sym));
assert(abs(u_num_fun - u_num_sym) <= 1e-10*abs(u_num_sym));

fprintf('\nALL CHECKS PASSED\n');
