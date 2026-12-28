## Summary

Proves in Lean the written results on [shattered matchings](https://github.com/1337isnot1337/solved-conjectures/tree/bc0cc6dead5a2e1dbd5ede92a42df7c94b4bcf66/results/shattered-matchings), which answer questions of Frankl and Pach.

- For every r ≥ 2, each maximal intersecting family on n points shatters a system of ⌊n/(2r−1)⌋ disjoint r-element sets. No guarantee better than n/(2r−1) + C·n·(log n/n)^((r−1)/(2(2r−1))) is possible, where C depends only on r.
- For families of n/2-element sets, the upper bound improves. For matchings it is (2/7 + o(1))n.
- The exact number of sets that forces a t-separable family, and the exact number that forces t disjointly representable members.

The status is **complete** (✅). No published theorem is assumed. The gap between n/4 and 2n/7 for matchings and n/2-element sets stays open, as in the written note. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/bc0cc6dead5a2e1dbd5ede92a42df7c94b4bcf66/results/shattered-matchings/FORMALIZATION.md).

## One detail in the note on n/2-element sets

SLICE.md states the lower bound n/4 ≤ k₂(n). The module proves it for every even n ≥ 4. It also proves that k₂(2) = 0, so the bound fails for n = 2 unless it is rounded down.

## Facts that are proved instead of cited

The Chernoff bounds, the tournament theorem of Erdős, Dilworth's theorem for finite preorders and the lower bound of Frankl and Pach for separable families are proved in the module.

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ShatteredMatchings` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
