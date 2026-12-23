import Submission

/-! Axioms of the final theorem, checked against MathDB's frozen statement (see scripts/verify.sh). -/

example : Problem.Target := Submission.solution
#print axioms Submission.solution
