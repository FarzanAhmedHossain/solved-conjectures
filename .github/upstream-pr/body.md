## Summary

Partial Lean formalization of [Frankl–Füredi's zero-or-two problem](results/frankl-furedi-zero-two/), a partial-results entry in CONTENTS (no README row).

**Proved, with no hypotheses:**
- `FranklFurediZeroTwo.frankl_furedi_zero_two_lower_bound`: for all $`r\ge2`$ and $`n\ge r+1`$ there is $`H\subseteq\binom{[n]}r`$ with $`\lvert H\rvert\ge\binom nr/(800r^2)`$ such that every $`(r+1)`$-set contains exactly 0 or 2 members of $`H`$. This is the finite theorem of PROOF.md.
- `frankl_furedi_even_cap_lower_bound`: for fixed $`k\ge1`$, every $`(r+1)`$-set contains an even number of edges, at most $`2k`$, with an explicit bound of order $`r^{-1-1/k}`$. The constant 800 and the prime window are the formalizer's choices; PROOF.md gives only the order.
- `parent_zero_or_two`: the parity test on a parent, the core of the construction. Bertrand's postulate comes from Mathlib.

**Not formalized:** the asymptotic constant $`3/(2e)-o(1)`$.

## Checks

- `lake build Conjectures.FranklFurediZeroTwo` succeeds, and the file compiles with `-DwarningAsError=true`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moved to `docs/lean-status.md` as Partial. CONTENTS, the landing page, the audit or review file, the verification guide and HISTORY are updated.
- All local repository validators pass. `check_github_math.py` is left to CI, because the GitHub Markdown API is unreachable here.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head, and none overlaps.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
