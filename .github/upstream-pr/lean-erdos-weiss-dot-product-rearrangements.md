## Summary

Proves in Lean the [written results](https://github.com/1337isnot1337/solved-conjectures/blob/7b9fa46f3685a78f8d1d722e6469e6734e42542c/results/erdos-weiss-dot-product-rearrangements/PROOF.md) for [Erdős–Weiss's rearranged dot products](https://github.com/1337isnot1337/solved-conjectures/tree/7b9fa46f3685a78f8d1d722e6469e6734e42542c/results/erdos-weiss-dot-product-rearrangements):

- a pair whose rearranged sums fill the ray from their minimum without the subsequences of condition (2);
- disjoint swaps do not give all the sums, both in Young's example and in two full-ray pairs;
- the unique realization of D+1 with cycles of every finite length, and the gap under any fixed cycle bound.

The goal of the [mission](https://github.com/1337isnot1337/solved-conjectures/blob/7b9fa46f3685a78f8d1d722e6469e6734e42542c/integrations/prove2me/missions/erdos-weiss-unbounded-cycle-lengths) follows directly. That was checked in a scratch file that is not committed, and the mission files are not changed.

The status is **complete** (✅). The two Erdős–Weiss theorems that the written proof only quotes are not formalized. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/7b9fa46f3685a78f8d1d722e6469e6734e42542c/results/erdos-weiss-dot-product-rearrangements/FORMALIZATION.md). No gap turned up in the written argument.

## Checks

- `lake build Conjectures.ErdosWeissDotProducts` succeeds under the default lakefile (`-M4500`), with narrow imports.
- The audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ErdosWeissDotProducts` with the headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the landing page, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the statements adversarially against every claim of the written pages. It found no false or vacuous statement and listed some intermediate estimates without an exact counterpart, which are now proved. This is not independent human review.

## Search for existing Lean

Before starting I checked upstream `main`, pull requests and issues, the research branch, `lean/`, `integrations/` and public Lean code (a bounded search). The only Lean found was the mission goal files with proof placeholders.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
