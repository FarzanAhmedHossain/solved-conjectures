## Summary

Proves in Lean the theorem of the [written proof](https://github.com/1337isnot1337/solved-conjectures/blob/d6ada3854481509e3be1b36b0b7753ef88268a63/results/erdos-szemeredi-weak-delta-systems/PROOF.md) for [Erdős–Szemerédi's weak Δ-system question](https://github.com/1337isnot1337/solved-conjectures/tree/d6ada3854481509e3be1b36b0b7753ef88268a63/results/erdos-szemeredi-weak-delta-systems):

- a family of sets of size $`\lfloor(\log n)^2\rfloor`$ on $`n`$ points with no weak Δ-triple can exceed every fixed power of $`n`$;
- the quantitative lower bound for other set sizes, the matching upper bound for binary trees with nested cores, and the four-cycle example.

`sparse_uniform_lower_bound` and `square_log_power_gain`, the goals of the [weak Δ-system mission](https://github.com/1337isnot1337/solved-conjectures/blob/d6ada3854481509e3be1b36b0b7753ef88268a63/integrations/prove2me/missions/erdos-weak-delta-sparse-uniform), follow from the module in a few lines. That was checked in a scratch file that is not committed, and the mission files are not changed.

The status is **complete** (✅). The upper bound for binary trees is proved by a direct counting argument with Jensen's inequality in place of entropy. The separate short argument in the review page and the historical comparisons are not formalized, and nothing is claimed about the optimal growth; see [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/d6ada3854481509e3be1b36b0b7753ef88268a63/results/erdos-szemeredi-weak-delta-systems/FORMALIZATION.md). No gap turned up in the written argument.

## Checks

- `lake build Conjectures.ErdosWeakDeltaSystems` succeeds under the default lakefile (`-M4500`), about 1,450 lines, with narrow imports.
- The audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom; one finite example uses `decide +kernel`.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ErdosWeakDeltaSystems` with the headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay. `main` then gained one commit; the branch was updated to it, and the README, Markdown, site and script tests were rerun, but the Lean gate was not.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the landing page, the verification guide and `HISTORY.md` are updated.
- An agent reviewed the statements adversarially against every claim of the written pages. It found no false or vacuous statement and suggested three short lemmas, which are added. This is not independent human review.

## Search for existing Lean

Before starting I checked upstream `main`, open pull requests and issues, the research branch, `lean/`, `integrations/` and public Lean code. The only Lean found was the mission goal files with proof placeholders.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
