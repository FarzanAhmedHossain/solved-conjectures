## Summary

Proves in Lean the written results on [Lehner's problem on universal graphs for classes with few balls](https://github.com/1337isnot1337/solved-conjectures/tree/9a5019a1f476c357ec7355e22c7b3a41b05a886e/results/small-class-universal):

- **Theorem 1.** A class of locally finite graphs with at most C^r rooted balls of each radius r ≥ 1 has a countable graph of finite maximum degree that contains every member as an induced subgraph. The explicit degree bound is included.
- **Problem 35.3.** The same holds when the balls are counted without roots, so the answer is negative.
- **Theorem 2.** If f is nondecreasing, f(r) ≥ 2^r and the limsup of f(r)^(1/r) is infinite, some class of connected graphs of maximum degree 3 with at most f(r) balls for all large r has no such host, even for ordinary subgraphs.
- **Corollary.** The exponential bound is exactly the right condition.
- The remarks on countably many hosts, on weaker maps, and on an exponential bound at only infinitely many radii are proved too.

The status is **complete** (✅). The remarks that trees of maximum degree 3 and planar graphs of bounded degree have hosts are not formalized. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/9a5019a1f476c357ec7355e22c7b3a41b05a886e/results/small-class-universal/FORMALIZATION.md).

## Difference from the written proof

Lemma 3 of the text counts good perfect matchings by a switching argument. The Lean proof uses explicit matchings from a finite 2-group of 2×2 matrices instead, and proves Lemma 4 for those. Lemma 3 as stated is therefore not formalized. The statement of Theorem 2 is unchanged.

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.SmallClassUniversal` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
