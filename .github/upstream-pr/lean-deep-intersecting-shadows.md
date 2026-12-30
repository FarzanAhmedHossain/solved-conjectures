## Summary

Formalizes the written proof on [intersecting families with bounded chains](https://github.com/1337isnot1337/solved-conjectures/tree/9ce83810250671eb31726103c121c1405feaf3ca/results/deep-intersecting-shadows), the odd case of the question of Balogh, Linz and Patkós. The status is **complete** (✅): no published theorem is assumed.

**Proved**

- For fixed t, k ≥ 1 and all large n with n+t odd, the exact maximum size of a family of subsets of an n-element set in which any two members share at least t points and no k+1 members form a chain. An explicit family attains it.
- The originally conjectured value is right for all large n exactly when (t−1)(k−1) ≤ 1.
- The corresponding shadow problem of Li and Wu: for t ≥ 1, k ≥ 2 and large r, the optimal families are exactly the ones described in the note.
- The finite ranges of the note, including the case t = k = 2 at all orders r ≥ 3.
- The reduction of Li and Wu, which the note cites, is proved here.

**Not covered**

- The size of the large-order thresholds, and the general finite question of Li and Wu. The note leaves both open.
- A classification of the optimal families in the original problem, which the note does not claim.

**Different from the text**

- Uniqueness in Theorem 1 comes from reversing the shifts instead of the equality case of the Erdős–Ko–Rado theorem.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/9ce83810250671eb31726103c121c1405feaf3ca/results/deep-intersecting-shadows/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.DeepIntersectingShadows` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
