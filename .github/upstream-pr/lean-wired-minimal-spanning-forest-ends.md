## Summary

Formalizes the written result on [one end in the wired minimal spanning forest](https://github.com/1337isnot1337/solved-conjectures/tree/58cd781f29b799d35f84a6ce8c49bdf33acc06b5/results/wired-minimal-spanning-forest-ends). It concerns a question of Lyons, Peres and Schramm (2006), also Question 11.13 in the book of Lyons and Peres.

**Proved without further hypotheses**

- **Theorem 2.** On an infinite connected graph with bounded degrees and positive Cheeger constant, if there is no infinite cluster at the critical value (A) and finite clusters above it have exponential tails (B), then almost surely every tree of the forest has one end. (A) and (B) are part of the theorem.
- Lemmas 1 and 2 and the more general condition of Remark 2.
- The forest has no cycles, and almost surely all its trees are infinite.
- A connected locally finite quasi-transitive graph whose automorphism group is not unimodular is nonamenable (Soardi–Woess, Salvatori).

**Derived from two published theorems**

The status is **partial** (🟡). Theorem 1, one end for all nonamenable quasi-transitive graphs and in particular in the nonunimodular case, assumes two published theorems that are not proved in Lean:

- Hutchcroft 2016, Theorem 1, which gives (A).
- Hermon and Hutchcroft 2021, Theorem 4.1, which gives (B).

Both are stated for all graphs in the class of the source. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/58cd781f29b799d35f84a6ce8c49bdf33acc06b5/results/wired-minimal-spanning-forest-ends/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.WiredMinimalSpanningForestEnds` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status-partial.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
