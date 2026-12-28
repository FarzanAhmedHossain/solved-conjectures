## Summary

Proves in Lean the mathematical part of the written results on [Rothberger's property and the Sorgenfrey line](https://github.com/1337isnot1337/solved-conjectures/tree/65a001515c5e64933621188b09bcc5ead0fef424/results/rothberger-property-sorgenfrey), on Problem 534Z(e) in Volume 5 of Fremlin's *Measure Theory*.

A set in a space has Rothberger's property if, for every sequence of open covers of the space, one member can be chosen from each so that the chosen sets cover the set. The problem asks whether the same sets of real numbers have the property for the usual topology and for the Sorgenfrey topology.

- They are the same exactly if every strong measure zero set of irrational numbers has the property in the space of irrational numbers.
- So they differ under Martin's axiom, in particular under the continuum hypothesis, and agree under the Borel conjecture.
- Facts that the written proof cites from Fremlin's book are proved here, not assumed.

The status is **partial** (🟡). The written answer is that the question is independent of ZFC. That also needs the consistency of the continuum hypothesis and Laver's theorem that the Borel conjecture is consistent, and neither is formalized. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/65a001515c5e64933621188b09bcc5ead0fef424/results/rothberger-property-sorgenfrey/FORMALIZATION.md).

## Difference from the written proof

One direction of the equivalence uses binary digits instead of continued fractions. The separating set under the hypothesis on Martin's axiom is constructed directly.

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.RothbergerPropertySorgenfrey` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status-partial.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
