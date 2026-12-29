## Summary

Proves in Lean the written result on [diameter and neighbor counts](https://github.com/1337isnot1337/solved-conjectures/tree/fe73c78dc9bcb2e6db3dbfb156a4a36fc7d66612/results/chen-diameter-conjecture). It gives the bound of Chen's Conjecture 3.4 for labels c at most the maximum degree k.

Let G be a connected graph with maximum degree k and girth 2s−1 or 2s. Every vertex has exactly c neighbors one step closer to a vertex at distance s, and exactly a neighbors at the same distance from a vertex at distance s−1. Assume 2 ≤ c ≤ k and a ≤ c.

- The diameter is at most 2²⁵(s−1)³ k/c.
- For s ≥ 3 and c ≥ 3 it is at most 2²⁵(s−1)³ log k / log c. The constant improves to 134(s−1) for large k.
- At s = 2 it is at most 2k/c + 1.
- If c ≤ k is dropped, odd cycles show that no such bound holds, because the condition at distance s is then empty.

The status is **complete** (✅). No published theorem is assumed. One intermediate bound that the written proof derives from a citation is replaced by a direct estimate, with the same final bounds. Terwilliger's general conjecture for a > c stays open. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/fe73c78dc9bcb2e6db3dbfb156a4a36fc7d66612/results/chen-diameter-conjecture/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ChenDiameterConjecture` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
