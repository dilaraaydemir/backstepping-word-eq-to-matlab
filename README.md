# backstepping-word-eq-to-matlab

**Write a backstepping control design in Word. Get a verified control law in MATLAB, ready for Simulink.**

An agent skill for Claude Code and OpenAI Codex (AI coding agents). The agent does the algebra in MATLAB, MATLAB checks every step, and you make the design decisions.

![How it works: Word document → agent → MATLAB → Simulink-ready output](docs/workflow-v2.png)

## What it does

1. **Reads your Word document.** It can be as short as the state equations, or a half-finished derivation with the remaining steps written in words ("Choose V", "Solve for u", "Take derivative"). Errors in the hand-solved part are reported, never silently fixed.
2. **Asks you** every design decision the document leaves open, such as the Lyapunov function, before deriving anything.
3. **Derives and verifies** the control law symbolically in MATLAB: V̇ along the true dynamics must equal the target, for example −Σkᵢzᵢ².
4. **Delivers** Simulink-ready MATLAB functions and a report.

It covers backstepping and adaptive backstepping. The system must be in strict-feedback form: each equation is driven by the next state, and u appears only in the last one.

### At a glance

Input (`examples/00_reference_tracking`), the whole Word document:

```
ẋ1 = x1² + x2,   ẋ2 = x3,   ẋ3 = u
Find u such that x1 − r → 0
```

Output, after the agent's design questions are answered:

```
φ2 = ṙ − x1² − k1(x1 − r)
u  = u_fun(x1, x2, x3, r, ṙ, r̈, r⃛, k1, k2, k3)      % polynomial, no singularities
check: V̇ + k1z1² + k2z2² + k3z3² = 0                  (symbolic, along the true dynamics)
```

With k1 = k2 = k3 = 1 the law is identical to the author's hand-derived solution.

## Quick start

**1. You need:** MATLAB with Symbolic Math Toolbox (tested on R2025b), Claude Code or OpenAI Codex, [pandoc](https://pandoc.org/installing.html) (reads the Word file), and the [MATLAB Agentic Toolkit](https://www.mathworks.com/products/matlab-agentic-toolkit.html), which connects your agent to MATLAB. In the toolkit installer, choose your agent, and when it asks for skill groups, select **math-and-optimization**.

**2. Install the skill.** There are two ways.

*Ask your agent.* Give it the link to this repository and ask it to install the skill, then restart the agent:

```
Install the skill from https://github.com/dilaraaydemir/backstepping-word-eq-to-matlab
```

*By hand.*
1. On this page, click **Code → Download ZIP** and unzip it.
2. Inside the unzipped folder, find the folder `backstepping-word-eq-to-matlab/` that contains `SKILL.md` (it is one level down, next to `examples/`).
3. Copy that folder into your agent's skills folder. Create the skills folder if it does not exist yet.

   | Agent | Skills folder |
   |---|---|
   | Claude Code | `~/.claude/skills/` (Windows: `C:\Users\<you>\.claude\skills\`) |
   | OpenAI Codex | `~/.agents/skills/` (Windows: `C:\Users\<you>\.agents\skills\`) |

   The result should be, for example, `C:\Users\<you>\.claude\skills\backstepping-word-eq-to-matlab\SKILL.md`. On Windows, folders starting with a dot may be hidden: type the path into the File Explorer address bar.
4. Restart the agent. To check, type `/` in Claude Code or run `/skills` in Codex: `backstepping-word-eq-to-matlab` should be listed.

Either way, the agent installs only the skill. MATLAB, pandoc and the MATLAB Agentic Toolkit have to be installed by you.

**3. Run it:** open the agent in a folder with your Word document and call the skill by name:

```
/backstepping-word-eq-to-matlab  Derive the control law in my_document.docx     (Claude Code)
$backstepping-word-eq-to-matlab  Derive the control law in my_document.docx     (Codex)
```

Answer the agent's questions. When it is done, open `REPORT.md` in the new output folder. The Simulink function is `Vin_fun.m` (or `u_fun.m`).

**If the agent cannot reach MATLAB**, run `shareMATLABSession()` in MATLAB and restart the agent.

To try it first, use `examples/00_reference_tracking/input_document.docx` and compare your result with the author's solution in `examples/00_reference_tracking/reference/`.

## Examples

| Folder | What it shows |
|---|---|
| `examples/00_reference_tracking` | The simplest example: x1 tracks a reference r(t). Comes with the author's full worked solution (derivation, MATLAB code, a picture of the Simulink model), so you can compare. The agent's law equals the author's for k1 = k2 = k3 = 1. |
| `examples/01_backstepping_pump` | Gear pump, state equations only. The law matches the author's own solution exactly and runs in Simulink. |
| `examples/02_adaptive_pump` | Adaptive version with two unknown parameters. The agent found 3 sign errors in the document and added a tuning-function term the document was missing. |
| `examples/03_adaptive_three_parameters` | Three unknown parameters. Full tuning-function design. |

Each example folder has a README with the questions the agent asked, the answers given, and the file to open first.

## Output

Everything goes into a new folder, `<document-name>_<YYYY-MM-DD_HHMMSS>/`:

| File | Content |
|---|---|
| `REPORT.md` | Decisions, errors found in the document, final law, verification, open questions |
| `deriv_*.m` | The derivation |
| `*_fun.m` | Simulink-ready functions |
| `results.mat` | All derived quantities |
| `checks/` | Everything that proves the result: document checks, verification scripts, raw outputs |

**Before wiring a function into Simulink, check its input order** in the first line of the `*_fun.m` file.

## Testing

Tested on 14 documents in Claude Code; the 3 hardest were run twice more and gave identical laws. Also run from a fresh install on a second computer. Every result was checked independently. See [TESTING.md](TESTING.md).

**Claude Code and Codex.** The skill was developed in Claude Code and also tested in OpenAI Codex on all four examples. Codex produced the same control laws (symbolic difference 0; ~1e-15 numerically for example 02). Its reports were shorter, it ran a simulation only when asked, and in example 01 it skipped some document checks.

## Limitations

- **You answer the design questions.** The agent does not choose the Lyapunov function or sign assumptions on its own, so you need basic control knowledge.
- **Long chains give very large laws** that need high derivatives of the input signals (an 8-state chain needed the 6th derivative). Obtaining them is up to you.
- **Not tuned for hardware.** Actuator saturation and parameter projection are flagged in the report but not built into the Simulink functions.
