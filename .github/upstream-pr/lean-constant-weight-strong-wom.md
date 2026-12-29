## Summary

Proves in Lean the written result on [constant-weight strong write-once memory codes](https://github.com/1337isnot1337/solved-conjectures/tree/ee6b35c50bf44e9e729c52b0220231abff876b69/results/constant-weight-strong-wom). It answers a construction problem of En Gad, Yaakobi, Jiang and Bruck.

The state is a set of S available positions among n. For each message the encoder writes a subset with exactly W positions, and the decoder sees this subset only.

- There are three fixed programs that construct the tables, encode and decode in time at most C(n+1)ᵏ, for all W ≤ S ≤ n.
- For fixed densities the number of message bits is S·H₂(W/S) up to an error of order n·log log n/log n. The rate attains the capacity.
- Every such code, with any encoder and decoder, has at most binom(S, W) messages, so the rate is optimal.
- The same code gives low-power cooling codes, and their optimal limiting rate is proved in both directions.

**Running time.** Mathlib has no practical library for polynomial-time algorithms. The development defines a small language of programs on finite binary trees. Every instruction is charged the full size of its input and output, and numbers are unary. The bound is a bound in this model. The simulation on Turing machines is not formalized. In particular the statement for Turing machines in the draft goal in `integrations/prove2me/missions/constant-weight-strong-wom` is not proved here.

With this reading of running time the status is **complete** (✅). No published theorem is assumed. If you prefer a statement for Turing machines, the label should be partial.

Some steps of the algorithm differ from the written construction. The page lists them. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/ee6b35c50bf44e9e729c52b0220231abff876b69/results/constant-weight-strong-wom/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ConstantWeightStrongWom` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
