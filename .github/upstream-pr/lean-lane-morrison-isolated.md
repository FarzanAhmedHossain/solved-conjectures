## Summary

Proves in Lean the written results on [isolated edges in proper rainbow saturation](https://github.com/1337isnot1337/solved-conjectures/tree/1c3d0d9e462f5fd7733e4ca9954960e8a534d46e/results/lane-morrison-isolated). They answer Question 5.7 of Lane and Morrison.

A graph forces H if every proper edge coloring of it contains a rainbow copy of H. The number sat*(n, H) is the least number of edges of a graph on n vertices that does not force H but does so after any missing edge is added. The question asks whether sat*(n, H) is bounded in n if H has a component that is a single edge.

- The answer is no. For all large k, adding a disjoint edge to K_k does not change sat*(n, K_k), and this number grows linearly in n.
- The same holds for any added graph whose components have at most h vertices, if it has at most b·k³/log k vertices in total, where b > 0 depends only on h.
- The order k³/log k cannot be improved, even for matchings.
- The least n such that K_n forces K_k has order k³/log k.

The status is **complete** (✅). No published theorem is assumed. The results of Alon, of Babai, and of Alon, Lefmann and Rödl that the written proof cites are not used as hypotheses. The coloring lemma reuses the local lemma from YanPengSparsePerfection. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/1c3d0d9e462f5fd7733e4ca9954960e8a534d46e/results/lane-morrison-isolated/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.LaneMorrisonIsolated` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
