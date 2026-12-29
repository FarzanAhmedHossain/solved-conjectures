## Summary

Proves in Lean the written bounds for [Rosen's greedy pair count](https://github.com/1337isnot1337/solved-conjectures/tree/340a5bae1f6bf6d1783b982e3190f55e1cfd4cc1/results/erdos-954-rosen-sequence). They are a partial result on Erdős problem 954. The question itself, a fourth-root estimate for the error, stays open and is not claimed.

Rosen's sequence starts with 0, 1 and then always takes the least n for which fewer than n pairs of the terms so far have sum at most n. Let R(n) be the number of pairs with sum at most n in the whole sequence, without the pair (0, 0).

- n ≤ R(n) ≤ 5n/4 for every n.
- R(n) ≤ 1.247n + 3√n for every n, so limsup R(n)/n ≤ 1.247.
- The definition is checked: the greedy rule determines the sequence, and the first twelve terms are as listed on the page.

The status is **complete** (✅) for the written result. There are no assumptions. The written proof uses two computer checks up to 16,000,000. A change in the argument reduces the range to 1,000,000, and the Lean kernel evaluates the checks there.

The statistics printed by the Python verifier are not formalized. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/340a5bae1f6bf6d1783b982e3190f55e1cfd4cc1/results/erdos-954-rosen-sequence/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.Erdos954RosenSequence` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these bounds. The public repository of Dominik-O22 has a Lean proof of an eventual bound with the factor 1.95, which is weaker.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
