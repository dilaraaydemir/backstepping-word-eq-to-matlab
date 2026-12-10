# Report — Backstepping reference tracking

*Translated from the agent's Turkish report. The content is unchanged; only the file list in §8 reflects the copy in this repository.*

## 1. Document, scope, decisions
- Document: `input_document.docx` (= `../input_document.docx`), one section: "Backstepping reference tracking".
- Output folder: `input_document_2026-12-10_231235/` (= `agent_output/` here).
- Decisions (user: "All as recommended. No reference code."):
  - S1: The document had no written step list → the standard backstepping steps T1–T7 were applied.
  - S2: z1 = x1 − r, z2 = φ2 − x2, z3 = φ3 − x3.
  - S3: V = ½z1² + ½z2² + ½z3² (positive definite).
  - S4: z1z2 → TERM2, z2z3 → TERM3; target V̇ = −k1z1² − k2z2² − k3z3².
  - S5: k1, k2, k3 > 0.
  - S6: r, ṙ, r̈ depend on time; r⃛ appears only in u.
  - S7: simplified u + `u_fun.m`.
  - S8: no reference solution.

## 2. Errors in the solved part
None. E1a–c match the document (`checks/side_by_side.md`). The system is in strict-feedback form: the coefficient of the next state is 1 in every row, and u appears only in the last row. The relative degree is 3, so the r⃛ given in the document is enough.

## 3. Steps
| Step | Done | Result | Verification |
|---|---|---|---|
| T1 | z1 = x1 − r, x2 = φ2 − z2, x3 = φ3 − z3 | ż1 = x1² + φ2 − z2 − ṙ | — |
| T2 | V, V̇ | V̇ = z1ż1 + z2ż2 + z3ż3 | — |
| T3 | V̇ = z1·TERM1 + z2·TERM2 + z3·TERM3 | TERM1 = x1² + φ2 − ṙ; TERM2 = φ̇2 − φ3 − z1; TERM3 = φ̇3 − u + z2 | `assert`: difference 0 |
| T4 | ziTERMi = −kizi² | φ2, φ3, u (below) | bracket conditions: residual 0 |
| T5 | φ̇2, φ̇3 (`diff` + dynamics + ṙ, r̈, r⃛) | no u in φ̇3 | independent derivative by the chain rule: difference 0 |
| T6 | z2, z3 substituted | u(x1, x2, x3, r, ṙ, r̈, r⃛) | no placeholder left (`assert`) |
| T7 | V̇ with the true dynamics and the derived u | V̇ = −k1z1² − k2z2² − k3z3² | difference 0 |

Intermediate results:

- φ2 = ṙ − k1(x1 − r) − x1²
- φ3 = φ̇2 − z1 + k2z2
- u = φ̇3 + z2 + k3z3

## 4. Final control law
Simplified form (MATLAB output, collected by gains):

```
u = (R - X1)*k1*k2*k3
  + (Rdot - X1^2 - X2)*(k1*k2 + k1*k3 + k2*k3)
  + (R + Rddot - X1 - X3 - 2*X1*X2 - 2*X1^3)*(k1 + k3)
  + (Rddot - 2*X1*X2 - 2*X1^3 - X3)*k2
  + Rdddot + 2*Rdot - 6*X1^4 - 8*X1^2*X2 - 2*X2^2 - 2*X1*X3 - 2*X1^2 - 2*X2
```

(X1..X3 = x1..x3, R = r, Rdot = ṙ, Rddot = r̈, Rdddot = r⃛.)

- **Signals needed:** x1, x2, x3, r, ṙ, r̈, r⃛
- **Assumptions:** k1, k2, k3 > 0. Derivatives up to r⃛ must be bounded and known.
- **Singularity:** None. u is a polynomial (degree 4) in the states and reference signals; its denominator is 1. So there is no 0/0 risk and the law is defined everywhere.
- **Stability:** z = 0 is globally exponentially stable (V̇ = −Σkizi² ≤ −2·min(ki)·V). Hence x1 − r → 0. All states are inside V; there is no internal dynamics. Also, if z1, z2, z3 and the r-signals are bounded, x1, x2, x3 are bounded.
- **Simplification:** Simplified and unsimplified u agree at 5 random points (`digits(50)`, relative difference 0). Relative difference between `u_fun` and the symbolic expression: 1.6e-16.
- **Simulation:** r = sin t, k = [2 2 2], `ode45` (the system is not stiff), t = 0–10 s.

  | Initial condition | \|x1 − r\| at t = 10 | max \|u\| |
  |---|---|---|
  | [1, 0, 0] | 2.6e-6 | 31 |
  | [−1.5, 1, −1] | 3.2e-6 | 7.8 |
  | [2, −2, 1] | 4.5e-6 | 137 |

  **Warning:** because of the x1⁴ term, u grows quickly for a large initial error. A real actuator may saturate.

**Simulink inputs (in order):** `u_fun(X1, X2, X3, R, Rdot, Rddot, Rdddot, k1, k2, k3)`

## 5. Code choices (differences from the author's usual constructs)
- **z1 is an expression:** defined as `z1 = x1(t) - r(t)`, not a placeholder symbol. In the author's regulation template x1 is the error itself; for tracking, the derivative of r(t) must come in automatically through `diff`.
- **Separate names:** `x2_new`, `x3_new` are used, so x2(t), x3(t) keep their time dependence.
- **Coefficients taken with `diff(…, z2)`:** no division by z, so no 0/0.
- **Explicit `subs` lists and `for ii = 1:5` loops:** after each loop an `assert` confirms that no placeholder is left.
- **Reference signals:** `r(t)`, `rdot(t)`, `rddot(t)` are defined as functions of time. Their derivatives are linked to ṙ, r̈, r⃛ through `d_syms → d_vals`.
- **No "Physical values" section:** the document has no physical parameters; the model is already in its final variables.

## 6. Reference comparison
No reference code (S8).

## 7. External questions
None.

## 8. Files
- `README.md`: file guide
- `REPORT.md`: this report
- `deriv_tracking.m`: derivation (T1–T7) and export
- `u_fun.m`: control law for Simulink
- `results.mat`: `phi2_sym`, `phi3_sym`, `u_sym` (unsimplified) and `phi2_simp`, `phi3_simp`, `u_simp`
- `checks/source/equations.md`: pandoc output of the Word file
- `checks/inventory.md`: sections, solved part, steps, symbol table, S decisions
- `checks/side_by_side.md`: document ↔ MATLAB LaTeX comparison
- `checks/chk_document.m`: strict-feedback and relative-degree check
- `checks/verify_tracking.m`: step-by-step and closed-loop Lyapunov checks
- `checks/analysis_tracking.m`: denominators/singularities, random-point test, simulation
- `checks/run_all_checks.m`: runs the checks and appends the output to `analysis_results.md`
- `checks/analysis_results.md`: raw outputs. The first two runs (23:15:02, 23:15:10) stopped half way because of a variable clash in the saving script and an `isPolynomial` error. Under the rules they were not deleted; the valid complete run is 23:15:19.
