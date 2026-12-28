## Summary

Proves in Lean the written results on [interleaving points on convex curves](https://github.com/1337isnot1337/solved-conjectures/tree/68252eb6452230d88764e5d3b78cd0751ba9e380/results/interleaving-convex-curves). They concern a question of Alon, Kaplan, Nivasch, Sharir and Smorodinsky.

**Earlier work.** The linear bound was first proved by Infinilux, who also published a Lean proof of the theorem on blocks with the constant 32. This PR formalizes the later proof of this repository, which has the constant 13, and the results around it. The entry stays unranked. The Lean files were written from the written proof here, without use of that code.

- For every set A of 13d+1 points on a convex curve in ℝᵈ some point of conv A lies in the convex hull of every set that is interleaving with A.
- On the moment curve ⌊3d/2⌋ − 1 points are not enough.
- The theorem on blocks behind the first point is proved for all sequences of bounded order, with the lemma on random sign changes and its constant.
- Corollaries: smaller weak nets for points on convex curves, and the bound c₀(d, r) ≤ 13dr for alternating Tverberg partitions, also with t removed points.

The status is **complete** (✅) for all numbered results. No published theorem is assumed. The written proof of the corollary on weak nets cites a bound on interval chains. The Lean proof replaces it by a combinatorial bound that is proved in the module.

Not formalized: the quoted bounds of other authors and the remarks on the later constant 6 and on other random variables. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/68252eb6452230d88764e5d3b78cd0751ba9e380/results/interleaving-convex-curves/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.InterleavingConvexCurves` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems with the constant 13, of the lower bound or of the corollary on weak nets. The earlier Lean proof by Infinilux is described above.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
