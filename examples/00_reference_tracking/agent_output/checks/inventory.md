# Inventory — input_document.docx

*Translated from the agent's Turkish inventory.*

## Sections
1. "Backstepping reference tracking" (single section)

## Solved part
- E1a: ẋ1 = x1² + x2
- E1b: ẋ2 = x3
- E1c: ẋ3 = u
- E2: goal x1 − r → 0 (t → ∞), r(t) known; ṙ, r̈, r⃛ available.

The system is in strict-feedback form: each equation adds the next state linearly (coefficient 1), and u appears only in the last equation. Relative degree 3 → the law needs derivatives up to r⃛ (given in the document).

## Step list
The document has NO written step list. Proposed standard backstepping steps (to be confirmed with S2):

- T1: Error variables: z1 = x1 − r, z2 = φ2 − x2, z3 = φ3 − x3 (sign as in the author's template: z = φ − x).
- T2: Choose V = ½z1² + ½z2² + ½z3²; compute V̇ (substitute x2 = φ2 − z2, x3 = φ3 − z3).
- T3: Rearrange so that V̇ = z1·TERM1 + z2·TERM2 + z3·TERM3; cross terms go to the next TERM (z1·z2 → TERM2, z2·z3 → TERM3). Coefficients with `diff`.
- T4: Choose zi·TERMi = −ki·zi² → φ2, φ3, u with `isolate`.
- T5: φ̇2, φ̇3: `diff(…, t)` + substitute the system dynamics and ṙ, r̈, r⃛.
- T6: Substitute z2, z3 → u(x1, x2, x3, r, ṙ, r̈, r⃛).
- T7: Closed-loop check: V̇ = −k1 z1² − k2 z2² − k3 z3².

## Notation
| Document | MATLAB | Meaning | Kind | Time-dependent | Assumption |
|---|---|---|---|---|---|
| x1,x2,x3 | x1(t) x2(t) x3(t) | states | state | yes | real |
| u | u | control input | input | — | real |
| r | r(t) | reference | signal | yes | real |
| ṙ, r̈, r⃛ | rdot(t), rddot(t), rdddot | reference derivatives | signal | yes | real |
| — | z1 z2 z3 | error variables | auxiliary | — | real |
| — | phi2 phi3 | virtual controls | auxiliary | — | real |
| — | k1 k2 k3 | gains | constant | no | positive |

## Physical values
None in the document (the model is already in its final variables). The "Physical values" section will not be used.

## Questions and decisions
User answer (2026-12-10): "All as recommended. No reference code."

| No | Question | Decision |
|---|---|---|
| S1 | Steps | T1–T7 as above |
| S2 | Error sign | z1 = x1 − r, z2 = φ2 − x2, z3 = φ3 − x3 |
| S3 | Lyapunov | V = ½z1² + ½z2² + ½z3² |
| S4 | Cross terms / target | z1z2 → TERM2, z2z3 → TERM3; V̇ = −k1z1² − k2z2² − k3z3² |
| S5 | Gains | k1, k2, k3 > 0 |
| S6 | Time | r, ṙ, r̈ depend on time; r⃛ only in u |
| S7 | Output | simplified u + u_fun.m (inputs x1,x2,x3,r,rdot,rddot,rdddot,k1,k2,k3) |
| S8 | Reference | none |
