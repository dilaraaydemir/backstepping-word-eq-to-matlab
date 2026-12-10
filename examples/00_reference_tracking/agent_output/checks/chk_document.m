cd(fileparts(mfilename('fullpath')));

%% Assignment
syms X1 X2 X3 u real
x = [X1; X2; X3];

%% Define system (E1a-c)
f = [X1^2 + X2; X3; u];

%% Strict-feedback form check
% row i may depend only on x1..x(i+1); x(i+1) must enter linearly with a nonzero constant
% coefficient; u may appear only in the last row
J = jacobian(f, [x; u]);
for ii = 1:3
    later = J(ii, ii+2:end);
    assert(all(isAlways(later == 0)), 'row %d depends on later states or u', ii);
    nextCoe = J(ii, ii+1);
    assert(isempty(symvar(nextCoe)) && nextCoe ~= 0, 'next state enters nonlinearly in row %d', ii);
    fprintf('row %d: strict-feedback OK, coefficient of next state = %s\n', ii, char(nextCoe));
end

%% Relative degree from x1 to u
y = X1;
dyn = f;
rd = 0;
for ii = 1:3
    y = jacobian(y, x) * dyn;
    rd = rd + 1;
    if has(y, u)
        break
    end
end
fprintf('relative degree = %d (u enters at derivative %d of x1)\n', rd, rd);
fprintf('x1^(3) = %s\n', char(expand(y)));

%% LaTeX for side_by_side.md
fprintf('LaTeX E1a: %s\n', latex(f(1)));
fprintf('LaTeX E1b: %s\n', latex(f(2)));
fprintf('LaTeX E1c: %s\n', latex(f(3)));
