## Summary

Proves in Lean the written results on [flats in convex tilings](https://github.com/1337isnot1337/solved-conjectures/tree/8dcc544119061d7c507e72658b5dff1999456bc2/results/klee-tricot-flats). They decide the "at most" version of a 1987 conjecture of Klee and Tricot.

The conjecture concerns countable tilings of a complete metric linear space by closed convex sets with nonempty interior. Suppose that the supporting functionals at every boundary point of a tile span a space of dimension at most s. The question is whether every tile contains a flat of codimension at most s.

- This holds exactly if s = 1 or the space has at most s linearly independent continuous linear functionals.
- So it fails for every s ≥ 2 in every ℝᵈ with d > s and in every Banach space of infinite dimension.
- For every s there is such a tiling of the space of dimension s(s+1)/2 with a bounded tile.

**Which statement this is.** The paper prints "codimension at least s", which is trivially true, and this is also proved. Reading it as "at most" is an inference of the written proof, and no published erratum is known.

The status is **complete** (✅). No published theorem is assumed. The case s = 1, which the written proof takes from the paper, is proved here with the Baire category theorem. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/8dcc544119061d7c507e72658b5dff1999456bc2/results/klee-tricot-flats/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.KleeTricotFlats` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
