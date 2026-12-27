## Summary

Proves in Lean the written theorems on the [Alon–Erdős–Holzman–Krivelevich saturation conjecture](https://github.com/1337isnot1337/solved-conjectures/tree/5bfeed2e3aafe14c9202b0da337d9a6aaa7e762d/results/alon-erdos-holzman-krivelevich):

- for every k ≥ 4 and 2/3 ≤ c < 1 the least core value is 2(k−2), which gives Conjecture 1;
- for 2/3 < c < 1 the minimum number of edges under the degree cap ⌊cn⌋ is 2(k−2)n + O(1);
- the uniform bounds when the clique size varies, and the order of the least possible maximum degree;
- Hajnal's clique inequality, proved inline.

The status is **complete** (✅) for the written theorems. The finite Python checks and the comparisons with earlier work are not reproduced. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/5bfeed2e3aafe14c9202b0da337d9a6aaa7e762d/results/alon-erdos-holzman-krivelevich/FORMALIZATION.md). No published theorem is assumed.

## Checks

- `lake build Conjectures.AlonErdosHolzmanKrivelevich` and a strict compile under `-M4500` succeed.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.AlonErdosHolzmanKrivelevich` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the landing page, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages and the authors' manuscript. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

Before starting I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no existing proof.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
