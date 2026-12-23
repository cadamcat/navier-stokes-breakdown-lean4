# Verification record

Environment: Lean 4.33.1, Mathlib `0df444a360eaa60ab8c11dca51a86af692955474` (tag v4.33.1), formal-conjectures
`e04cc601840dd7a37f89b821a67f3a9e3c38d9c3`, macOS, 23 December 2026. One Lake project holding this repository's
`NavierStokes/` and `Submission.lean`, plus MathDB's genuine frozen module and its `Challenge.lean` from
mathdb-lean/problems `a112aa3920fb2ca51721c59b0fb85732c340fe72`.

| Check | (C), branch `main` | (D), branch `periodic` |
| --- | --- | --- |
| Frozen module SHA-256 (first 16 hex digits = MathDB `target_hash`) | `98653b0c7ef5ef47…` | `539ada7d7b4cb22d…` |
| `Submission.solution : Problem.Target` builds | yes | yes |
| `#print axioms Submission.solution` | [propext, Classical.choice, Quot.sound] | [propext, Classical.choice, Quot.sound] |
| Control 1: MathDB's `Challenge.lean` (the statement with `sorry`) reports `sorryAx` | yes | yes |
| Control 2: changing the force clause in the frozen module (`t` → `2 * t` in the decay weight) breaks `Submission` inside the force-condition lemma | yes | yes |

Not run: Comparator.
