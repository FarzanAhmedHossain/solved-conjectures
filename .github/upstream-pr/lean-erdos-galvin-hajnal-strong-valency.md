## Summary

Proves in Lean, in part, the written results on [Erdős–Galvin–Hajnal strong valency](https://github.com/1337isnot1337/solved-conjectures/tree/f89d0c7715848882421f4c9fc9ab6d76aeb5c969/results/erdos-galvin-hajnal-strong-valency):

- the transversal hypothesis implies the assertion of Problem 1, which includes the statement of the [formalization goal](https://github.com/1337isnot1337/solved-conjectures/blob/f89d0c7715848882421f4c9fc9ab6d76aeb5c969/integrations/prove2me/missions/erdos-galvin-hajnal-strong-valency);
- a Kurepa tree gives the transversal rows;
- Máté's counterexample from a dense ideal, and the refutation from a dense nonstationary ideal;
- the local coloring results and the two examples.

The status is **partial** (🟡). Not formalized: Solovay's theorem that V=L gives a Kurepa tree, the consistency theorems of Gödel and Woodin, and therefore both consistency implications and the independence of the assertion from ZFC. The hypotheses (transversal rows, Kurepa tree, dense ideal) are assumptions of the theorems. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/f89d0c7715848882421f4c9fc9ab6d76aeb5c969/results/erdos-galvin-hajnal-strong-valency/FORMALIZATION.md). The mission files are not changed.

## Checks

- `lake build Conjectures.ErdosGalvinHajnalStrongValency` succeeds with narrow imports.
- The audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ErdosGalvinHajnalStrongValency` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the landing page, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

Before starting I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search). The only Lean found for this result was the mission goal and definitions.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
