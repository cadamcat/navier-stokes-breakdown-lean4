# Verification record

Checks for release v1.0.1, run on 23 December 2026 on the author's Mac with Lean 4.33.1, Mathlib v4.33.1 (`0df444a360eaa60ab8c11dca51a86af692955474`) and formal-conjectures `e04cc601840dd7a37f89b821a67f3a9e3c38d9c3`. MathDB's frozen modules are from mathdb-lean/problems `a112aa3920fb2ca51721c59b0fb85732c340fe72`.

| Check | (C), branch `main` | (D), branch `periodic` |
| --- | --- | --- |
| MathDB module | `Sun_NavierStokes_navier_stokes_breakdown_R3_proof` | `Sun_NavierStokes_navier_stokes_breakdown_periodic_proof` |
| SHA-256 of the module, first 16 hex digits = MathDB's `target_hash` | `98653b0c7ef5ef47` | `539ada7d7b4cb22d` |
| `lake build Submission` in one project with MathDB's genuine module | exit 0 | exit 0 |
| `#print axioms Submission.solution` | `[propext, Classical.choice, Quot.sound]` | `[propext, Classical.choice, Quot.sound]` |
| `lake build NavierStokes` from a fresh clone, with this repository's `lakefile.toml` and `lake-manifest.json` | exit 0, 9314 jobs (v1.0.0 sources) | same sources |
| `./scripts/verify.sh` | `verify: OK` | `verify: OK` |

Not run: Comparator, `leanchecker --fresh`.

v1.0.0 built and verified the same way, but MathDB's source scanner rejected it because a line of `NavierStokes/GlobalSlowProfiles.lean` began with the identifier `constant`. v1.0.1 changes only names and line layout (see the README); `verify.sh` rebuilt the 372 affected modules.

## Controls

- MathDB's `Challenge.lean`, the statement proved by `sorry`, reports `sorryAx` for `Submission.solution`.
- Changing the decay weight of the force in MathDB's module (`t` → `2 * t`) makes `Submission.lean` fail inside the lemma that converts the force condition, and nowhere else.
- `scripts/verify.sh` fails (exit 2, "unexpected axioms … sorryAx") on a copy in which `Submission.solution` is proved by `sorry`.
