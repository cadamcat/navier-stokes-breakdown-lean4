# Authors and attribution

Yao Xu ([@cadamcat](https://github.com/cadamcat)) is the author and maintainer of this formalization project.

The mathematical theorem was proved by OpenAI in *Finite time blowup for Navier–Stokes* (2026), and OpenAI formalized it in Lean in [openai/NavierStokesAndEuler](https://github.com/openai/NavierStokesAndEuler). This repository does not claim a new mathematical solution or a new formal proof of the theorem. Its contribution is the transfer of OpenAI's proof to Lean 4.33.1 and Mathlib v4.33.1 ([BACKPORT.patch](BACKPORT.patch)) and the proof [Submission.lean](Submission.lean) of MathDB's frozen formal statement from OpenAI's theorem.

The author planned, directed and reviewed the work, using AI coding assistants; all proofs and their dependencies are checked by the Lean kernel.

The sources this repository uses, and their licenses, are listed in [THIRD_PARTY.md](THIRD_PARTY.md).
