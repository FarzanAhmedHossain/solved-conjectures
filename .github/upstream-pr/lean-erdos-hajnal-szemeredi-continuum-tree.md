## Summary

Proves in Lean the [continuum tree construction](https://github.com/1337isnot1337/solved-conjectures/blob/72bc08e231acd432702b1ac61f8675e70a327af8/results/erdos-hajnal-szemeredi-independence/continuum-tree.md) for the [Erdős–Hajnal–Szemerédi independence-ratio problem](https://github.com/1337isnot1337/solved-conjectures/tree/72bc08e231acd432702b1ac61f8675e70a327af8/results/erdos-hajnal-szemeredi-independence). The entry had no Lean work in the shared package. The status is **partial**.

- `exists_continuum_graph`: there is a graph of order continuum, with chromatic number exactly $`\aleph_1`$, in which every nonempty set of $`n`$ vertices has an independent set of size at least $`(n+1)/3`$.
- `problem2_of_continuum_hypothesis`: assuming the continuum hypothesis, stated as an explicit hypothesis of the theorem and not as an axiom, there is a graph of order and chromatic number $`\aleph_1`$ with a uniform positive independence fraction on all finite vertex sets.

The Lean proof organizes some steps differently from the written page; the differences are listed in [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/72bc08e231acd432702b1ac61f8675e70a327af8/results/erdos-hajnal-szemeredi-independence/FORMALIZATION.md). No gap turned up in the written argument.

**What is not covered:** the opposite consistency direction (the iteration and forcing proofs), so Lean does not prove independence from ZFC; the relative consistency of the continuum hypothesis; the Baire tree refinement and the pseudotree obstruction; and priority of the construction, which the written page says has not been established. Without the continuum hypothesis the graph does not have the order the problem asks for.

## Checks

- `lake build Conjectures.ErdosHajnalSzemerediContinuumTree` succeeds under the default lakefile (`-M4500`), 547 lines, with narrow imports.
- Both audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ErdosHajnalSzemerediContinuumTree` with both theorems required, passes: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker becomes 🟡 and its Lean count line is updated, and `CONTENTS.md`, the landing page, the construction page's verification sentence, the verification guide and `HISTORY.md` are updated. The README, Markdown, site, script-test and math checks on the changed pages pass locally.
- An agent reviewed the statements adversarially against the written pages, without running Lean. It found them faithful, with registration and wording fixes that are applied. This is not independent human review.

## Search for existing Lean

Before starting I checked upstream `main`, the open pull requests, `lean/`, `integrations/` and public Lean code. The mission files for this entry state other results (the coloring criterion and the Hall-ratio separation), not this graph. No Lean proof of this construction turned up.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
