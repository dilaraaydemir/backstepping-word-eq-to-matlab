
## Run 2026-12-10 23:15:02

### analysis_tracking.m

```
row 1: strict-feedback OK, coefficient of next state = 1
row 2: strict-feedback OK, coefficient of next state = 1
row 3: strict-feedback OK, coefficient of next state = 1
relative degree = 3 (u enters at derivative 3 of x1)
x1^(3) = u + 2*X1*X3 + 8*X1^2*X2 + 2*X2^2 + 6*X1^4
LaTeX E1a: {X_{1}}^2+X_{2}
LaTeX E1b: X_{3}
LaTeX E1c: u
```

## Run 2026-12-10 23:15:10

### chk_document.m

```
row 1: strict-feedback OK, coefficient of next state = 1
row 2: strict-feedback OK, coefficient of next state = 1
row 3: strict-feedback OK, coefficient of next state = 1
relative degree = 3 (u enters at derivative 3 of x1)
x1^(3) = u + 2*X1*X3 + 8*X1^2*X2 + 2*X2^2 + 6*X1^4
LaTeX E1a: {X_{1}}^2+X_{2}
LaTeX E1b: X_{3}
LaTeX E1c: u
```

### verify_tracking.m

```
T3 rearrangement: assert passed in deriv_tracking.m
T4 phi2 bracket: residual = 0
T5 phi2_dot vs chain rule: residual = 0
T5 phi3_dot vs chain rule: residual = 0
T4 phi3 bracket: residual = 0
T7 closed loop Vdot + k1 z1^2 + k2 z2^2 + k3 z3^2 = 0
u_simp - u_sym = 0
u_fun vs u_simp at random point: rel diff = 1.581e-16

ALL CHECKS PASSED
```

## Run 2026-12-10 23:15:19

### chk_document.m

```
row 1: strict-feedback OK, coefficient of next state = 1
row 2: strict-feedback OK, coefficient of next state = 1
row 3: strict-feedback OK, coefficient of next state = 1
relative degree = 3 (u enters at derivative 3 of x1)
x1^(3) = u + 2*X1*X3 + 8*X1^2*X2 + 2*X2^2 + 6*X1^4
LaTeX E1a: {X_{1}}^2+X_{2}
LaTeX E1b: X_{3}
LaTeX E1c: u
```

### verify_tracking.m

```
T3 rearrangement: assert passed in deriv_tracking.m
T4 phi2 bracket: residual = 0
T5 phi2_dot vs chain rule: residual = 0
T5 phi3_dot vs chain rule: residual = 0
T4 phi3 bracket: residual = 0
T7 closed loop Vdot + k1 z1^2 + k2 z2^2 + k3 z3^2 = 0
u_simp - u_sym = 0
u_fun vs u_simp at random point: rel diff = 1.581e-16

ALL CHECKS PASSED
```

### analysis_tracking.m

```
phi2 = Rdot + k1*(R - X1) - X1^2
phi3 = (R - X1)*k1*k2 + (Rdot - X1^2 - X2)*k1 + (Rdot - X1^2 - X2)*k2 + (R + Rddot - X1 - 2*X1*X2 - 2*X1^3)
u    = (R - X1)*k1*k2*k3 + (Rdot - X1^2 - X2)*k1*k2 + (Rdot - X1^2 - X2)*k1*k3 + (R + Rddot - X1 - X3 - 2*X1*X2 - 2*X1^3)*k1 + (Rdot - X1^2 - X2)*k2*k3 + (Rddot - 2*X2*X1 - 2*X1^3 - X3)*k2 + (R + Rddot - X1 - X3 - 2*X1*X2 - 2*X1^3)*k3 + (Rdddot - 8*X1^2*X2 - 2*X1^2 - 2*X3*X1 - 2*X2^2 - 2*X2 - 6*X1^4 + 2*Rdot)
number of terms in expanded u: 35
LaTeX u: \mathrm{Rdddot}+2\,\mathrm{Rdot}-2\,X_{2}+k_{1}\,\left(R-X_{1}\right)-k_{2}\,\left(X_{3}-\mathrm{Rddot}+2\,X_{1}\,\left({X_{1}}^2+X_{2}\right)+k_{1}\,\left({X_{1}}^2-\mathrm{Rdot}+X_{2}\right)\right)-k_{1}\,\left(X_{3}-\mathrm{Rddot}+2\,X_{1}\,\left({X_{1}}^2+X_{2}\right)\right)-2\,X_{1}\,\left(X_{3}+2\,X_{1}\,\left({X_{1}}^2+X_{2}\right)\right)-2\,{X_{1}}^2-k_{3}\,\left(X_{1}-\mathrm{Rddot}-R+X_{3}+2\,X_{1}\,\left({X_{1}}^2+X_{2}\right)-k_{2}\,\left(\mathrm{Rdot}-X_{2}+k_{1}\,\left(R-X_{1}\right)-{X_{1}}^2\right)+k_{1}\,\left({X_{1}}^2-\mathrm{Rdot}+X_{2}\right)\right)-2\,{\left({X_{1}}^2+X_{2}\right)}^2
denominators: phi2 -> 1, phi3 -> 1, u -> 1
total polynomial degree of u in states and r-signals: 4
point 1: rel diff = 0.0
point 2: rel diff = 0.0
point 3: rel diff = 0.0
point 4: rel diff = 0.0
point 5: rel diff = 0.0
IC [ 1.0  0.0  0.0]: |x1-r| at t=10: 2.61e-06, max|x1-r| on t in [5,10]: 2.11e-04, max|u|: 31.0
IC [-1.5  1.0 -1.0]: |x1-r| at t=10: 3.19e-06, max|x1-r| on t in [5,10]: 1.74e-04, max|u|: 7.8
IC [ 2.0 -2.0  1.0]: |x1-r| at t=10: 4.47e-06, max|x1-r| on t in [5,10]: 3.79e-04, max|u|: 137.0
```
