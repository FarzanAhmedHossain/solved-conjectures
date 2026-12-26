## Summary

Proves in Lean the theorems of the [written proof](https://github.com/1337isnot1337/solved-conjectures/blob/b1f8b769e8d2425fcb5fe6531178e751f960a77d/results/erdos-triangle-degree-triples/PROOF.md) for [Caccetta–Erdős–Vijayan's triangle degree triples](https://github.com/1337isnot1337/solved-conjectures/tree/b1f8b769e8d2425fcb5fe6531178e751f960a77d/results/erdos-triangle-degree-triples), Sections 1–5:

- every graph with more than $`n^2/4`$ edges has a triangle whose sorted degrees exceed $`n/2`$, $`(\sqrt2-1)n`$ and $`n/3`$ together, and these constants are optimal;
- the sharp integer bound for each coordinate at every admissible edge count, the extremal number, the strict edge thresholds and the exact-density statements.

`sharp_triangle_degrees` and `feasible_triples_iff` have the same statements as the goals of the [triangle degrees](https://github.com/1337isnot1337/solved-conjectures/blob/b1f8b769e8d2425fcb5fe6531178e751f960a77d/integrations/prove2me/missions/cev-triangle-degrees) and [feasible triples](https://github.com/1337isnot1337/solved-conjectures/blob/b1f8b769e8d2425fcb5fe6531178e751f960a77d/integrations/prove2me/missions/cev-feasible-triples) missions. The mission files are not changed.

The status is **complete** (✅). The supplementary remarks, such as the greedy derivation from Faudree's choice and the numerical examples, are not formalized; see [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/b1f8b769e8d2425fcb5fe6531178e751f960a77d/results/erdos-triangle-degree-triples/FORMALIZATION.md), which also credits the earlier bounds. No gap turned up in the written argument.

## Checks

- `lake build Conjectures.ErdosTriangleDegreeTriples` succeeds under the default lakefile (`-M4500`), about 1,800 lines, with narrow imports.
- The audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ErdosTriangleDegreeTriples` with the headline theorems required, passes: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the landing and review pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests and the math check on the changed pages pass locally.
- An agent reviewed the statements adversarially against every claim of the written pages. It rated the coverage complete for the theorems, with wording fixes that are applied. This is not independent human review.

## Search for existing Lean

Before starting I checked upstream `main`, open pull requests and issues, the research branch, `lean/`, `integrations/` and public Lean projects. The only Lean found was the mission goal files with proof placeholders.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
