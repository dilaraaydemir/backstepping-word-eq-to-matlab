cd(fileparts(mfilename('fullpath')));

%% Assignment
syms t real
syms x1(t) x2(t) x3(t) r(t) rdot(t) rddot(t)
assume(x1(t), 'real')
assume(x2(t), 'real')
assume(x3(t), 'real')
assume(r(t), 'real')
assume(rdot(t), 'real')
assume(rddot(t), 'real')
syms rdddot real
syms k1 k2 k3 positive
syms z2 z3 phi2 phi3 phi2_dot phi3_dot u real          % placeholder symbols, resolved before every diff
placeholders = [phi2 phi2_dot phi3 phi3_dot z2 z3 u];

%% Define system (E1a-c)
x1_dot = x1(t)^2 + x2(t);
x2_dot = x3(t);
x3_dot = u;

%% Define new system dynamics (T1)
z1 = x1(t) - r(t);                                      % tracking error (E2), not a placeholder
x2_new = phi2 - z2;                                     % separate name, so x2(t) keeps its time dependence
x3_new = phi3 - z3;
z1_dot = x1_dot - rdot(t);
z2_dot = phi2_dot - x2_dot;
z3_dot = phi3_dot - x3_dot;

%% Subs (T2)
z1_dot_s = subs(z1_dot, [x2(t) x3(t)], [x2_new x3_new]);
z2_dot_s = subs(z2_dot, [x2(t) x3(t)], [x2_new x3_new]);
z3_dot_s = subs(z3_dot, [x2(t) x3(t)], [x2_new x3_new]);

%% Lyapunov function and its derivative (T2)
V    = z1^2/2 + z2^2/2 + z3^2/2;
Vdot = z1*z1_dot_s + z2*z2_dot_s + z3*z3_dot_s;

%% Define and rearrange terms (T3)
term1     = subs(z1_dot_s, [z2 z3], [0 0]);
z1_z2_coe = diff(z1_dot_s, z2)*z1;                      % coefficient by diff: no division by z2, no 0/0
z1_z3_coe = diff(z1_dot_s, z3)*z1;
term2     = subs(z2_dot_s, z3, 0) + z1_z2_coe;
z2_z3_coe = diff(z2_dot_s, z3)*z2;
term3     = z3_dot_s + z1_z3_coe + z2_z3_coe;
assert(isequal(simplify(Vdot - (z1*term1 + z2*term2 + z3*term3)), sym(0)), 'Vdot rearrangement is wrong');

%% Solve for xr and u (T4)
phi2_e = rhs(isolate(term1 == -k1*z1, phi2));
phi3_e = rhs(isolate(term2 == -k2*z2, phi3));
u_e    = rhs(isolate(term3 == -k3*z3, u));

%% Solve for xr dot (T5)
d_syms = [diff(x1(t),t) diff(x2(t),t) diff(x3(t),t) diff(r(t),t) diff(rdot(t),t) diff(rddot(t),t)];
d_vals = [x1_dot x2_dot x3_dot rdot(t) rddot(t) rdddot];
assert(~any(ismember(symvar(phi2_e), placeholders)), 'placeholder left before diff of phi2');
phi2_dot_e = subs(diff(phi2_e, t), d_syms, d_vals);

phi3_r = phi3_e;
for ii = 1:5                                            % repeated subs: one pass may leave placeholders
    phi3_r = subs(phi3_r, [phi2 phi2_dot z2], [phi2_e phi2_dot_e phi2 - x2(t)]);
end
assert(~any(ismember(symvar(phi3_r), placeholders)), 'placeholder left before diff of phi3');
phi3_dot_e = subs(diff(phi3_r, t), d_syms, d_vals);

%% Subs (T6): u in x1, x2, x3, r only
u_r = u_e;
for ii = 1:5
    u_r = subs(u_r, [phi2 phi2_dot phi3 phi3_dot z2 z3], [phi2_e phi2_dot_e phi3_r phi3_dot_e phi2 - x2(t) phi3 - x3(t)]);
end
assert(~any(ismember(symvar(u_r), placeholders)), 'placeholder left in u');

%% symfun to sym
syms X1 X2 X3 R Rdot Rddot Rdddot real
t_syms = [x1(t) x2(t) x3(t) r(t) rdot(t) rddot(t) rdddot];
p_syms = [X1 X2 X3 R Rdot Rddot Rdddot];
phi2_sym = subs(phi2_e, t_syms, p_syms);
phi3_sym = subs(phi3_r, t_syms, p_syms);
u_sym    = subs(u_r, t_syms, p_syms);

phi2_simp = simplify(phi2_sym);
phi3_simp = simplify(phi3_sym);
u_simp    = simplify(u_sym);

allowed = [X1 X2 X3 R Rdot Rddot Rdddot k1 k2 k3];
assert(all(ismember(symvar(u_simp), allowed)), 'unresolved symbol in u');

%% Save and export
save('results.mat', 'phi2_sym', 'phi3_sym', 'u_sym', 'phi2_simp', 'phi3_simp', 'u_simp');
matlabFunction(u_simp, 'File', 'u_fun', 'Vars', {X1, X2, X3, R, Rdot, Rddot, Rdddot, k1, k2, k3}, 'Outputs', {'u'});
