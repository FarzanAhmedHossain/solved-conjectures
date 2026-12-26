## Summary

Proves in Lean the fixed-parameter theorem of [Erdős's edge-deletion question at fixed dichromatic number](https://github.com/1337isnot1337/solved-conjectures/tree/2414eb508f097f9ccea9a564ab46822331e8fc15/results/erdos-vertex-critical-orientations):

- $`e-f_d(e,k)\ge(k-1)\sqrt{2e}`$, and for each fixed $`k\ge3`$ and every large $`e`$ the maximum exists with $`e-f_d(e,k)\le C_k\sqrt e`$;
- $`f_d(e,2)=0`$ for $`e\ge3`$, and the only graph vertex-critical at value 1 is a single vertex.

`extremal_deletion` collects these and has the same statement as the goal of the [vertex-critical orientations mission](https://github.com/1337isnot1337/solved-conjectures/blob/2414eb508f097f9ccea9a564ab46822331e8fc15/integrations/prove2me/missions/erdos-vertex-critical-orientations). The mission files are not changed.

**What is not covered:** the uniform and balanced estimates for growing parameters, and their two missions. The status is therefore **partial** (🟡), although the question named in the ranked entry is formalized in full. Two steps are done differently from the written proof; see [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/2414eb508f097f9ccea9a564ab46822331e8fc15/results/erdos-vertex-critical-orientations/FORMALIZATION.md). No gap turned up in the written argument.

## Checks

- `lake build Conjectures.ErdosVertexCriticalOrientations` succeeds under the default lakefile (`-M4500`), about 1,700 lines, with narrow imports.
- The five audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ErdosVertexCriticalOrientations` with those theorems required, passes: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the landing and source pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests and the math check on the changed pages pass locally.
- An agent reviewed the statements adversarially against the written pages, without building. It found them faithful and non-vacuous, with wording fixes that are applied. This is not independent human review.

## Search for existing Lean

Before starting I checked upstream `main`, open pull requests, the research branch, `lean/`, `integrations/`, the claim thread's latest comments and public Lean code. I found no existing proof; the mission goal is a proof placeholder.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
