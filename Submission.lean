/-
Copyright 2026 Yao Xu.
Released under the Apache License, Version 2.0; see LICENSE.

MathDB #315852, statement 0bc5fe86-65d4-40ca-9457-ef76ceddba4e: alternative (C),
breakdown of forced Navier-Stokes solutions on Euclidean three-space.

The mathematics is OpenAI's: `NavierStokes.ComparatorBridge.navier_stokes_breakdown_R3`
from openai/NavierStokesAndEuler at f9e8bc5b38b6e212696e8a30e3e91517af887bbd (Apache-2.0).
This file only moves that theorem across two textually identical copies of the
formal-conjectures definitions.  `Problem.*` and `NavierStokes.Comparator.*` are different
constants, so each `Prop`-valued structure is rebuilt field by field.  Every field is
definitionally equal: only `divergence` and `IsOnePeriodic` have to be unfolded.
-/

import FtpEvalBench.Sun_NavierStokes_navier_stokes_breakdown_R3_proof
import NavierStokes.ComparatorR3Theorem

set_option autoImplicit false

namespace Submission

variable {n : ℕ}

/-- Condition (4) on the initial velocity, from OpenAI's copy to MathDB's copy. -/
theorem initialVelocityConditionDecay
    {u₀ : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n)}
    (h : NavierStokes.Comparator.InitialVelocityConditionDecay u₀) :
    Problem.InitialVelocityConditionDecay u₀ where
  div_free := h.div_free
  smooth := h.smooth
  decay := h.decay

/-- Condition (5) on the force, from OpenAI's copy to MathDB's copy. -/
theorem forceConditionDecay
    {f : EuclideanSpace ℝ (Fin n) → ℝ → EuclideanSpace ℝ (Fin n)}
    (h : NavierStokes.Comparator.ForceConditionDecay f) :
    Problem.ForceConditionDecay f where
  smooth := h.smooth
  decay := h.decay

/-- A competing global finite-energy solution, from MathDB's copy to OpenAI's copy. -/
theorem existenceAndSmoothnessRn {nu : ℝ}
    {u₀ : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n)}
    {f v : EuclideanSpace ℝ (Fin n) → ℝ → EuclideanSpace ℝ (Fin n)}
    {p : EuclideanSpace ℝ (Fin n) → ℝ → ℝ}
    (h : Problem.NavierStokesExistenceAndSmoothnessRn nu u₀ f v p) :
    NavierStokes.Comparator.NavierStokesExistenceAndSmoothnessRn nu u₀ f v p where
  navier_stokes := h.navier_stokes
  div_free := h.div_free
  initial_condition := h.initial_condition
  velocity_smooth := h.velocity_smooth
  pressure_smooth := h.pressure_smooth
  integrable := h.integrable
  globally_bounded_energy := h.globally_bounded_energy

/-- MathDB's frozen alternative (C). -/
theorem solution : Problem.Target := by
  intro nu hnu
  obtain ⟨u₀, f, hu, hf, hno⟩ :=
    NavierStokes.ComparatorBridge.navier_stokes_breakdown_R3 nu hnu
  refine ⟨u₀, f, initialVelocityConditionDecay hu, forceConditionDecay hf, ?_⟩
  rintro ⟨v, p, h⟩
  exact hno ⟨v, p, existenceAndSmoothnessRn h⟩

end Submission
