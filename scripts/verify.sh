#!/usr/bin/env bash
# Check Submission.solution against MathDB's genuine frozen statement and require the standard axioms only.
# MathDB's module (named by the import in Submission.lean) and its Challenge.lean are fetched at a pinned commit,
# their hash is compared with MathDB's target_hash, and everything is built in .verify/, a Lake project that also
# requires formal-conjectures (the import FormalConjecturesUtil of MathDB's module; its Mathlib is the same v4.33.1).
set -euo pipefail
cd "$(dirname "$0")/.."
MATHDB=a112aa3920fb2ca51721c59b0fb85732c340fe72
FC=e04cc601840dd7a37f89b821a67f3a9e3c38d9c3
PROBLEM=315852
fail() { echo "verify: $*" >&2; exit 2; }
sha() { if command -v sha256sum >/dev/null; then sha256sum "$1"; else shasum -a 256 "$1"; fi | cut -d' ' -f1; }
mod=$(sed -nE 's/^import FtpEvalBench\.([A-Za-z0-9_]+)$/\1/p' Submission.lean | head -1)
[ -n "$mod" ] || fail "no 'import FtpEvalBench.<module>' line in Submission.lean"
v=.verify
mkdir -p "$v/FtpEvalBench/$mod" "$v/Verification"
raw=https://raw.githubusercontent.com/mathdb-lean/problems/$MATHDB/problems/$PROBLEM
curl -fsSL "$raw/$mod.lean" -o "$v/FtpEvalBench/$mod.lean"
curl -fsSL "$raw/$mod/Challenge.lean" -o "$v/FtpEvalBench/$mod/Challenge.lean"
curl -fsSL "$raw/problem.toml" -o "$v/problem.toml"
h=$(sha "$v/FtpEvalBench/$mod.lean" | cut -c1-16)
# target_hash of the [[task]] whose module is FtpEvalBench.$mod
want=$(awk -v m="module = \"FtpEvalBench.$mod\"" '/^\[\[task\]\]/{t=0} $0==m{t=1} t && /^ *target_hash = /{gsub(/[" ]/,"",$3); print $3; exit}' "$v/problem.toml")
[ -n "$want" ] || fail "no target_hash for FtpEvalBench.$mod in MathDB's problem.toml"
[ "$h" = "$want" ] || fail "MathDB's module hashes to $h, problem.toml records $want"
echo "verify: FtpEvalBench.$mod is MathDB's module at $MATHDB (target_hash $h)"
cp lean-toolchain Submission.lean "$v/"
cp Verification/Axioms.lean "$v/Verification/Axioms.lean"
rm -rf "$v/NavierStokes"; cp -R NavierStokes "$v/NavierStokes"
cat > "$v/lakefile.toml" <<TOML
name = "navier-stokes-verify"
defaultTargets = ["Submission"]

[[require]]
name = "formal_conjectures"
git = "https://github.com/google-deepmind/formal-conjectures"
rev = "$FC"

[[lean_lib]]
name = "NavierStokes"
globs = ["NavierStokes.+"]

[[lean_lib]]
name = "FtpEvalBench"
globs = ["FtpEvalBench.+"]
leanOptions = { autoImplicit = false, relaxedAutoImplicit = false }

[[lean_lib]]
name = "Submission"
TOML
cd "$v"
[ -f lake-manifest.json ] || lake update
grep -q 0df444a360eaa60ab8c11dca51a86af692955474 lake-manifest.json || fail "Mathlib is not v4.33.1"
lake exe cache get
lake build Submission "FtpEvalBench.$mod.Challenge"
out=$(lake env lean Verification/Axioms.lean 2>&1)
printf '%s\n' "$out"
report=$(printf '%s' "$out" | tr '\n' ' ' | sed -E 's/ +/ /g' | grep -oE "depends on axioms: \[[^]]*\]" || true)
[ "$report" = "depends on axioms: [propext, Classical.choice, Quot.sound]" ] || fail "unexpected axioms: ${report:-none}"
printf 'import FtpEvalBench.%s.Challenge\n#print axioms Submission.solution\n' "$mod" > Control.lean
lake env lean Control.lean 2>&1 | grep -q sorryAx || fail "control: MathDB's Challenge.lean did not show sorryAx"
echo "verify: OK (Submission.solution : Problem.Target, standard axioms; the sorry control shows sorryAx)"
