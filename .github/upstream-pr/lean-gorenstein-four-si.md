## Summary

Formalizes the written proof of [the Stanley–Iarrobino property in codimension four](https://github.com/1337isnot1337/solved-conjectures/tree/32e10323600890dec89b3754bc9a6997e218a40d/results/gorenstein-four-si). The status is **partial** (🟡), because one external theorem is an explicit hypothesis.

**Proved without assumptions**

- Over every field of characteristic zero, each SI-sequence beginning with 1, 4 is the Hilbert function of a standard graded Artinian Gorenstein algebra in four variables without linear relations.
- The growth condition in the definition agrees with the description by monomials and with the description by Hilbert functions of standard graded algebras.
- The worked example of the landing page is an SI-sequence exactly for 40 ≤ z ≤ 45, and algebras exist for these values.

**Proved from the hypothesis**

- Every Gorenstein Hilbert function in four variables is an SI-sequence, and hence the full characterization. The long row, the descent of the binary factor and the comparison on the surface are all proved.

**Assumed**

- `TwoSection`: killing two general linear forms leaves nothing above the middle degree. This is the two-section theorem in a December 2026 preprint of Torregrosa Jiménez. Its full text is not freely accessible, so the hypothesis follows the statement quoted in the written proof.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/32e10323600890dec89b3754bc9a6997e218a40d/results/gorenstein-four-si/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.GorensteinFourSI` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status-partial.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
