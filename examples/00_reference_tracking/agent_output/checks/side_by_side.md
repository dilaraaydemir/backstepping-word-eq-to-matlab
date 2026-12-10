# Solved part: document ↔ MATLAB

*Translated from the agent's Turkish file.*

| No | Document (pandoc LaTeX) | MATLAB `latex()` | Result |
|---|---|---|---|
| E1a | `{\dot{x}}_{1} = x_{1}^{2} + x_{2}` | `{X_{1}}^2+X_{2}` | same |
| E1b | `{\dot{x}}_{2} = x_{3}` | `X_{3}` | same |
| E1c | `{\dot{x}}_{3} = u` | `u` | same |
| E2 | `x_{1} - r \rightarrow 0`, `\dot{r},\ddot{r},\dddot{r}` available | relative degree 3 (`chk_document.m`) | consistent: u appears in the 3rd derivative of x1, r⃛ is enough |

Checks (`chk_document.m`):
- Strict-feedback form: in every row the coefficient of the next state is 1 (constant, nonzero), u only in the last row → OK.
- x1⁽³⁾ = u + 2x1x3 + 8x1²x2 + 2x2² + 6x1⁴.

No findings; no correction (`_corr`) needed.
