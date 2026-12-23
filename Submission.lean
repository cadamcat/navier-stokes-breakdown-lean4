/-
Copyright 2026 Yao Xu.
Released under the Apache License, Version 2.0; see LICENSE.

MathDB #315852, statement 08cec2e7-3693-4edd-a98c-f416c2c7abaf: alternative (D),
breakdown of forced Navier-Stokes solutions on the torus.

This file must be named `Submission.lean` at the root of its own branch.  It cannot share an
environment with the (C) submission: both frozen modules declare `Problem.divergence`,
`Problem.Target` and the other `Problem.*` names, so importing both is an error.

The mathematics is OpenAI's: `NavierStokes.ComparatorBridge.navier_stokes_breakdown_periodic`
from openai/NavierStokesAndEuler at f9e8bc5b38b6e212696e8a30e3e91517af887bbd (Apache-2.0).
-/

import FtpEvalBench.Sun_NavierStokes_navier_stokes_breakdown_periodic_proof
import NavierStokes.ComparatorTheorem

set_option autoImplicit false

namespace Submission

variable {n : ℕ}

/-- Condition (8) on the initial velocity, from OpenAI's copy to MathDB's copy. -/
theorem initialVelocityConditionPeriodic
    {u₀ : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n)}
    (h : NavierStokes.Comparator.InitialVelocityConditionPeriodic u₀) :
    Problem.InitialVelocityConditionPeriodic u₀ where
  div_free := h.div_free
  smooth := h.smooth
  isOnePeriodic := h.isOnePeriodic

/-- Conditions (8) and (9) on the force, from OpenAI's copy to MathDB's copy. -/
theorem forceConditionPeriodic
    {f : EuclideanSpace ℝ (Fin n) → ℝ → EuclideanSpace ℝ (Fin n)}
    (h : NavierStokes.Comparator.ForceConditionPeriodic f) :
    Problem.ForceConditionPeriodic f where
  smooth := h.smooth
  isOnePeriodic := h.isOnePeriodic
  decay := h.decay

/-- A competing global periodic solution, from MathDB's copy to OpenAI's copy. -/
theorem existenceAndSmoothnessPeriodic {nu : ℝ}
    {u₀ : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n)}
    {f v : EuclideanSpace ℝ (Fin n) → ℝ → EuclideanSpace ℝ (Fin n)}
    {p : EuclideanSpace ℝ (Fin n) → ℝ → ℝ}
    (h : Problem.NavierStokesExistenceAndSmoothnessPeriodic nu u₀ f v p) :
    NavierStokes.Comparator.NavierStokesExistenceAndSmoothnessPeriodic nu u₀ f v p where
  navier_stokes := h.navier_stokes
  div_free := h.div_free
  initial_condition := h.initial_condition
  velocity_smooth := h.velocity_smooth
  pressure_smooth := h.pressure_smooth
  isOnePeriodic_velocity := h.isOnePeriodic_velocity
  isOnePeriodic_pressure := h.isOnePeriodic_pressure

/-- MathDB's frozen alternative (D). -/
theorem solution : Problem.Target := by
  intro nu hnu
  obtain ⟨u₀, f, hu, hf, hno⟩ :=
    NavierStokes.ComparatorBridge.navier_stokes_breakdown_periodic nu hnu
  refine ⟨u₀, f, initialVelocityConditionPeriodic hu, forceConditionPeriodic hf, ?_⟩
  rintro ⟨v, p, h⟩
  exact hno ⟨v, p, existenceAndSmoothnessPeriodic h⟩

end Submission
