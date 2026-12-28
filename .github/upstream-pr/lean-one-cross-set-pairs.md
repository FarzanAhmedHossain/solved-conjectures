## Summary

Proves in Lean the written results on [1-cross intersecting set pair systems](https://github.com/1337isnot1337/solved-conjectures/tree/6dba06997c3da05a4a7d48587f0ede3be2de7c76/results/one-cross-set-pairs).

- There is an absolute ε > 0 such that a 1-cross intersecting system with sets of size at most a and b has at most exp((1 − ε)√(ab)) pairs. The version with a constant C and the removal of the constant are both stated.
- The limit of m(n,n,1)^(1/n) exists and is smaller than e. This answers Problem 6 of King, Van Magnan and Palmer.
- Their bound exp(√(ab)) and two small cases are included as checks.

The status is **complete** (✅) for the written theorems, with no published theorem assumed. The Lean gives no value for ε, and the value of the limit stays open. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/6dba06997c3da05a4a7d48587f0ede3be2de7c76/results/one-cross-set-pairs/FORMALIZATION.md).

## Difference from the written proof

The comparison of the two scales is proved with an explicit constant. The smooth comparison function is replaced by a discrete sequence, and the inequality of Karamata type is used in a form that needs only monotone weights.

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.OneCrossSetPairs` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
