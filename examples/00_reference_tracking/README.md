# Example 00 – Reference tracking, with a full reference solution

The simplest example, with a worked solution to compare against: a 3-state chain where x1 must track a reference r(t).

## Input
`input_document.docx` gives only the problem:

```
ẋ1 = x1² + x2,   ẋ2 = x3,   ẋ3 = u
Find u(x1, x2, x3, r) such that x1 − r → 0 as t → ∞
```

## Reference
`reference/author_reference_note.docx` is the author's own worked note: the hand derivation, the MATLAB code, and screenshots of the Simulink model and its tracking result. Open it only after running the agent, so the comparison is independent.

- `reference/author_reference_solution.m`: the author's MATLAB derivation, copied from the note.
- `reference/u_reference.m`: the author's final law as a function.

The author's final law (gains k1 = k2 = k3 = 1):

```
u = 3r + 5ṙ + 3r̈ + r⃛ − 3x1 − 5x2 − 3x3 − 6x1x2 − 2x1x3 − 5x1² − 6x1³ − 2x2² − 6x1⁴ − 8x1²x2
```

## Try it
1. Copy `input_document.docx` alone into an empty folder.
2. Run the skill on it (`/backstepping-word-eq-to-matlab` in Claude Code, `$backstepping-word-eq-to-matlab` in Codex).
3. Answer the questions. The recommended answers are fine: tracking of r(t), standard V = ½Σzᵢ², target V̇ = −Σkᵢzᵢ².
4. Compare: the agent keeps the gains k1, k2, k3 symbolic. With **k1 = k2 = k3 = 1** its law must equal the author's law above, whichever error sign convention you choose.

## Result
`agent_output/` is a run of the skill on `input_document.docx` (Claude Code, 2026-12-10), with all recommended answers accepted.

- The agent kept the gains symbolic. With **k1 = k2 = k3 = 1** its `u_fun.m` is identical to the author's law (symbolic difference 0).
- The closed-loop check gives V̇ + k1z1² + k2z2² + k3z3² = 0.
- The law is a polynomial: no singularities.
- Simulation (r = sin t, k = 2, three initial states): x1 tracks r with |x1 − r| < 1e-5 at t = 10 s. From a large initial error, max |u| reaches 137, which a real actuator may not allow.

## Notes
- The reference uses errors z2 = x2 − φ1, z3 = x3 − φ2 and implicit gains of 1. The agent asks for the sign convention and keeps general gains; the final law is the same.
- The law needs r, ṙ, r̈ and r⃛. In the author's Simulink model they come from a chain of integrators driven by r⃛.
