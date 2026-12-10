cd(fileparts(mfilename('fullpath')));
here = pwd;
addpath(fullfile(here, '..'));
S = load(fullfile('..', 'results.mat'));
syms X1 X2 X3 R Rdot Rddot Rdddot real
syms k1 k2 k3 positive

%% Final expressions
fprintf('phi2 = %s\n', char(S.phi2_simp));
fprintf('phi3 = %s\n', char(collect(expand(S.phi3_simp), [k1 k2])));
fprintf('u    = %s\n', char(collect(expand(S.u_simp), [k1 k2 k3])));
fprintf('number of terms in expanded u: %d\n', numel(children(expand(S.u_simp))));
fprintf('LaTeX u: %s\n', latex(S.u_simp));

%% Denominators (0/0 and singularities)
[~, d2] = numden(S.phi2_simp);
[~, d3] = numden(S.phi3_simp);
[~, du] = numden(S.u_simp);
fprintf('denominators: phi2 -> %s, phi3 -> %s, u -> %s\n', char(d2), char(d3), char(du));
fprintf('total polynomial degree of u in states and r-signals: %d\n', polynomialDegree(S.u_simp, [X1 X2 X3 R Rdot Rddot Rdddot]));

%% Simplified vs unsimplified at 5 random points
rng(42);
digits(50);
vars = [X1 X2 X3 R Rdot Rddot Rdddot k1 k2 k3];
for ii = 1:5
    p = 0.5 + 1.5*rand(1, numel(vars));
    a = vpa(subs(S.u_simp, vars, p));
    b = vpa(subs(S.u_sym, vars, p));
    fprintf('point %d: rel diff = %s\n', ii, char(vpa(abs(a - b)/abs(b), 5)));
end

%% Short simulation: r = sin(t), k = [2 2 2]
kk = [2 2 2];
ref = @(tt) [sin(tt); cos(tt); -sin(tt); -cos(tt)];
rhsFun = @(tt, x) closedLoop(tt, x, ref, kk);
ics = [1 0 0; -1.5 1 -1; 2 -2 1];
for jj = 1:size(ics, 1)
    [tt, xx] = ode45(rhsFun, [0 10], ics(jj, :).');
    uu = zeros(size(tt));
    for nn = 1:numel(tt)
        rv = ref(tt(nn));
        uu(nn) = u_fun(xx(nn,1), xx(nn,2), xx(nn,3), rv(1), rv(2), rv(3), rv(4), kk(1), kk(2), kk(3));
    end
    e = xx(:,1) - sin(tt);
    fprintf('IC [% .1f % .1f % .1f]: |x1-r| at t=10: %.2e, max|x1-r| on t in [5,10]: %.2e, max|u|: %.1f\n', ...
        ics(jj,:), abs(e(end)), max(abs(e(tt >= 5))), max(abs(uu)));
end

function dx = closedLoop(tt, x, ref, kk)
rv = ref(tt);
uu = u_fun(x(1), x(2), x(3), rv(1), rv(2), rv(3), rv(4), kk(1), kk(2), kk(3));
dx = [x(1)^2 + x(2); x(3); uu];
end
