## Summary

Formalizes the written result on [suitable sets in free topological groups](https://github.com/1337isnot1337/solved-conjectures/tree/eb6953e4b445f4f158ff4a564432ba186106ee3f/results/free-groups-suitable-sets), which answers Problems 4.1 to 4.3 of Tkachenko's 1997 survey. The status is **partial** (🟡), because one forcing step has no Lean proof.

A suitable set in a topological group is a discrete set that is closed together with the neutral element and generates a dense subgroup. All results hold for the free topological group F(X) and for the free abelian topological group A(X).

**Proved without assumptions**

- **Scattered spaces.** Some scattered compact Hausdorff space of cardinality 𝔠 has free groups without a suitable set.
- **Eberlein and Corson compact spaces.** Their free groups always have a suitable set.
- **Linearly ordered spaces.** For the cube [0,1]^ω₁ with the lexicographic order there is no suitable set.
- **Cardinality less than 𝔠, continuum hypothesis.** Under the continuum hypothesis there is always a suitable set.
- Graev's description of closed sets, the Hausdorff property of both free groups, and the negative answer to Problem 2.1 of the survey.

**Proved from an explicit hypothesis**

- **Cardinality less than 𝔠, negative answer.** If the combinatorial principle `PrincipleP` holds and ℵ₁ < 𝔠, there is a counterexample.

**Not proved**

- That `PrincipleP` holds after adding Cohen reals. Therefore the independence of ZFC is not a Lean theorem. The parts of this step that need no forcing are proved.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/eb6953e4b445f4f158ff4a564432ba186106ee3f/results/free-groups-suitable-sets/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.FreeGroupsSuitableSets` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status-partial.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
