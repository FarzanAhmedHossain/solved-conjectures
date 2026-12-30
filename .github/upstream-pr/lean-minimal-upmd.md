## Summary

Formalizes the written proof on [minimal actions with uniformly positive mean dimension](https://github.com/1337isnot1337/solved-conjectures/tree/7215c5daddf05de0549e537f929924b661ff2895/results/minimal-upmd), Question 4.48 of García-Ramos and Li. The status is **complete** (✅): no published theorem is assumed.

**Proved**

- Every countably infinite amenable group has a minimal action on a compact metrisable space with more than one point in which every open cover by two non-dense sets has positive mean dimension.
- Theorem 1 behind it, for every countably infinite group: a minimal subshift of [0,1]^Γ in which any two different points are independent in terms of continuous cubes.
- All lemmas of the note and the proposition on adding marker sets.
- The group has to be infinite: no minimal action of a finite group on a Hausdorff space with more than one point has the property.

**Published results that are proved here**

- Lebesgue's covering theorem for cubes, from the Brouwer fixed point theorem in the existing module `TreeTreewidthGrids.FixedPoint`.
- The limit in the definition of mean dimension exists and does not depend on the Følner sequence. This uses the Ornstein–Weiss lemma for monotone functions.

**Not covered**

- The remarks in Section 7 of the note, for example that the mean dimension of the whole action is at most 1.

**Different from the text**

- All levels of the construction share one alphabet with blank higher coordinates.
- The random set in Lemma 6 uses independent coins instead of uniform numbers.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/7215c5daddf05de0549e537f929924b661ff2895/results/minimal-upmd/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.MinimalUpmd` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
