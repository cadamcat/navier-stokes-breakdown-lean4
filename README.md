[English](README.md) | [简体中文](README_zh.md)

# navier-stokes-breakdown-lean4

A Lean 4 proof of finite-time breakdown for the forced incompressible Navier–Stokes equations on ℝ³, alternative (C) of the Clay Millennium problem, stated exactly as MathDB's frozen formal statement for problem [315852](https://mathdb.com/p/315852). The branch [`periodic`](../../tree/periodic) proves alternative (D), the same on the torus ℝ³/ℤ³.


**Branch `periodic`:** here `Submission.lean` proves alternative (D), MathDB module `FtpEvalBench.Sun_NavierStokes_navier_stokes_breakdown_periodic_proof` (`target_hash` `539ada7d7b4cb22d`): the same statement on the torus ℝ³/ℤ³, with periodic initial data and force, and no global smooth periodic solution. The rest of this README describes the branch `main`, alternative (C); everything else is shared.

- **Author:** Yao Xu ([@cadamcat](https://github.com/cadamcat)); see [authorship and attribution](AUTHORS.md).
- **Mathematics and formal proof:** OpenAI, *Finite time blowup for Navier–Stokes* (2026), and its Lean formalization [openai/NavierStokesAndEuler](https://github.com/openai/NavierStokesAndEuler). This repository moves that proof to Lean 4.33.1 and Mathlib v4.33.1, the environment MathDB checks submissions in, and connects it to MathDB's statement.
- Developed with AI assistance; all proofs are verified by the Lean 4 kernel.

## Main result

`Submission.solution : Problem.Target`, in [Submission.lean](Submission.lean).

`Problem.Target` is declared in MathDB's frozen module `FtpEvalBench.Sun_NavierStokes_navier_stokes_breakdown_R3_proof` ([mathdb-lean/problems](https://github.com/mathdb-lean/problems) at `a112aa3920fb2ca51721c59b0fb85732c340fe72`, `problems/315852`). MathDB supplies that module when it checks a submission; it is not copied here, and [scripts/verify.sh](scripts/verify.sh) fetches it. Its definitions are formal-conjectures' copy of Fefferman's official problem description. `Target` asserts: for every viscosity ν > 0 there are an initial velocity u₀ on ℝ³ that is smooth, divergence-free and decays with all its derivatives faster than any power of 1 + |x|, and a force f on ℝ³ × [0, ∞) that is smooth and decays in 1 + |x| + t in the same way, such that no pair (u, p) of smooth velocity and pressure on ℝ³ × [0, ∞) solves the Navier–Stokes equations with that data and has bounded energy.

The final theorem uses only the axioms `propext`, `Classical.choice` and `Quot.sound`. No proof in the repository uses `sorry` or an added axiom.

## Build and verify

Requirements: Git, curl and [elan](https://github.com/leanprover/elan), with `lake` on `PATH`. Run from the repository root:

```sh
lake exe cache get
./scripts/verify.sh
```

The first command fetches the compiled Mathlib cache for building the proof alone (`lake build`). The script fetches MathDB's frozen module and its `Challenge.lean` at the pinned commit and checks their hash against MathDB's `target_hash`. It then builds `Submission.lean` against them in a check project under `.verify/`, which also requires formal-conjectures `e04cc601` (same Mathlib), and prints the axioms of `Submission.solution` ([Verification/Axioms.lean](Verification/Axioms.lean)). It fails on a hash mismatch, on `sorryAx` or on any axiom other than the three above, and when MathDB's `Challenge.lean` (the statement proved by `sorry`) does not show `sorryAx`.

The checks of release v1.0.0 are recorded in [docs/verification.md](docs/verification.md).

## Layout

| Path | Content |
| --- | --- |
| [Submission.lean](Submission.lean) | `Submission.solution : Problem.Target`: rebuilds MathDB's structures from OpenAI's, field by field |
| [NavierStokes/](NavierStokes) | the 608 modules of OpenAI's proof of `NavierStokes.Comparator.navier_stokes_breakdown_R3` and `…_periodic`, 116 of them changed (see below) |
| [BACKPORT.patch](BACKPORT.patch) | every change against OpenAI's sources at `f9e8bc5b` |

MathDB's statement and OpenAI's are copies of the same formal-conjectures definitions (28 clauses, token for token). Lean treats the two copies as different constants, so `Submission.lean` rebuilds each `Prop`-valued structure field by field; every field is definitionally equal. Almost all changes in `BACKPORT.patch` are core lemmas that Lean 4.34 renamed; seven are side goals `n ≤ ∞` that the older Mathlib's `simp` no longer closes. In addition, no line begins with the word `constant`, which MathDB's source scanner reads as a Lean 3 `constant` declaration: OpenAI's function `GlobalSlowProfiles.constant` (the constant profile) is renamed `constProfile`, structure fields named `constant` are written `«constant»` where they begin a line (the same identifier), and comment lines are rewrapped.

See [THIRD_PARTY.md](THIRD_PARTY.md) for the sources and their licenses.
