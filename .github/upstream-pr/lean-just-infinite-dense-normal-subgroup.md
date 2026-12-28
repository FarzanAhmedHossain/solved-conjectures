## Summary

Proves in Lean the written result on [dense normal subgroups of just infinite groups](https://github.com/1337isnot1337/solved-conjectures/tree/f669c7eeff47d5f908aaf6a51a2e40721bb72159/results/just-infinite-dense-normal-subgroup). It answers Problem 3.2 in the list of Caprace and Monod.

- There is a hereditarily just infinite profinite group G that is not virtually abelian and has a proper dense normal subgroup N. The group G is prosoluble and countably based, and N is the normal closure of a finite set.
- N contains no nontrivial closed normal subgroup of G.
- In a second form of the theorem every nontrivial element of G lies in a finite set whose normal closure is dense and proper, and G is not finitely generated as a profinite group.
- The trivial example of ℤ in ℤ_p is included.

The status is **complete** (✅). No published theorem is assumed. The group is a variant of the written construction with simpler index sets, which shortens the proof of Lemma 1. The theorem of Nikolov and Segal is background in the written text. It is neither formalized nor used. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/f669c7eeff47d5f908aaf6a51a2e40721bb72159/results/just-infinite-dense-normal-subgroup/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.JustInfiniteDenseNormalSubgroup` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
