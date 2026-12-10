# README

*Translated from the agent's Turkish file guide.*

Open first: **REPORT.md**. The formula for Simulink: **u_fun.m**. The derivation: **deriv_tracking.m**.

| File | What | When to open it |
|---|---|---|
| REPORT.md | Result report: decisions, steps, final law, verification | first |
| u_fun.m | `u = u_fun(X1,X2,X3,R,Rdot,Rddot,Rdddot,k1,k2,k3)` | MATLAB Function block in Simulink |
| deriv_tracking.m | Symbolic derivation (T1–T7) and export | to inspect or reproduce the derivation |
| results.mat | φ2, φ3, u (simplified and unsimplified) | to work with the symbolic expressions |
| checks/ | Check scripts, inventory, raw outputs | for the details of the verification |

Note: `t2`, `t3`, … inside `u_fun.m` are temporary variables, not time.
