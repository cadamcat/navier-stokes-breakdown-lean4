# Navier–Stokes breakdown in Lean 4, on MathDB's toolchain

This repository proves, in Lean 4, alternative **(C)** of the Clay Millennium problem on Navier–Stokes
existence and smoothness, *breakdown of Navier–Stokes solutions on ℝ³*, exactly as MathDB states it for
problem [315852](https://mathdb.com/p/315852): for every viscosity ν > 0 there are smooth, divergence-free,
rapidly decaying initial data and a smooth, rapidly decaying force on ℝ³ for which no smooth solution with
bounded energy exists for all time. The branch [`periodic`](../../tree/periodic) proves alternative **(D)**,
the same on the torus ℝ³/ℤ³.

## Who did what

- **The mathematics and the Lean proof are OpenAI's**: *Finite time blowup for Navier–Stokes* and its
  formalization in [openai/NavierStokesAndEuler](https://github.com/openai/NavierStokesAndEuler) at
  `f9e8bc5b38b6e212696e8a30e3e91517af887bbd` (Apache 2.0), on Lean 4.34.0-rc2.
- **This repository** moves that proof to the environment MathDB checks submissions in, Lean 4.33.1 with
  Mathlib v4.33.1 (`0df444a360eaa60ab8c11dca51a86af692955474`), and connects it to MathDB's frozen statement:
  - `NavierStokes/`: the 608 files of OpenAI's proof cone; 97 are changed, as listed in
    [BACKPORT.patch](BACKPORT.patch). Almost all changes are names of core lemmas that Lean 4.34 renamed;
    seven are side goals `n ≤ ∞` that the older Mathlib's `simp` no longer closes.
  - `Submission.lean`: `Submission.solution : Problem.Target`. MathDB's statement and OpenAI's are
    token-for-token copies of the same formal-conjectures definitions, but Lean treats the two copies as
    different constants, so the file rebuilds each structure field by field; every field is
    definitionally equal.

## The statement

`Submission.lean` imports MathDB's frozen module
`FtpEvalBench.Sun_NavierStokes_navier_stokes_breakdown_R3_proof` (repository
[mathdb-lean/problems](https://github.com/mathdb-lean/problems), commit `a112aa39`, `problems/315852`,
`target_hash` `98653b0c7ef5ef47`). MathDB supplies that module when it checks a submission; it is not
copied here. Its definitions follow Fefferman's official problem description.

## Checking it locally

```sh
lake exe cache get
lake build NavierStokes
```

To check `Submission.lean` against the genuine statement, put MathDB's
`problems/315852/Sun_NavierStokes_navier_stokes_breakdown_R3_proof.lean` at
`FtpEvalBench/Sun_NavierStokes_navier_stokes_breakdown_R3_proof.lean` in a project that also requires
formal-conjectures `e04cc601` (whose Mathlib is the same v4.33.1), then build `Submission` and run
`#print axioms Submission.solution`. [VERIFICATION.md](VERIFICATION.md) records our run.

## Licence

Apache 2.0; see [LICENSE](LICENSE) and [NOTICE](NOTICE).

Prepared with AI assistance; the proofs are checked by the Lean kernel.
