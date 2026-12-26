## Summary

Proves in Lean the necessity half of the [entropy threshold](https://github.com/1337isnot1337/solved-conjectures/blob/78a3bd24508d9c2264f79fa136259ab1903a1f26/results/erdos-177-discrepancy/ENTROPY.md) from the [common-difference discrepancy entry](https://github.com/1337isnot1337/solved-conjectures/tree/78a3bd24508d9c2264f79fa136259ab1903a1f26/results/erdos-177-discrepancy). The entry had no Lean work in the shared package. The status is **partial**, and the Erdős 177 square-root endpoint stays open.

For a positive nondecreasing envelope $`g`$, and sign sequences whose sums along every progression of difference $`d`$ stay within $`C g(d)`$:

- `summable_of_positive_entropy`: positive entropy for some $`C`$ forces $`\sum_d 1/g(d)^2\lt\infty`$.
- `entropy_zero_of_not_summable` and `card_internalWords_lt_exp`: if the series diverges, the entropy is zero and the word counts grow subexponentially.
- `spectralMeasure_mutuallySingular`: in the divergent case, the spectral measure of any such stationary law is singular to Lebesgue measure.

No divergent envelope with an admissible sequence is exhibited, so the singularity statement may apply to no law; the formalization page says this.

**What is not covered:** the converse (the written proof relies on an unpublished preprint), and the finite estimates, fixed-step, orthogonality and automatic-sequence theorems. Some proof steps are replaced; see [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/78a3bd24508d9c2264f79fa136259ab1903a1f26/results/erdos-177-discrepancy/FORMALIZATION.md). No gap turned up in the written necessity argument.

## Checks

- `lake build Conjectures.Erdos177EntropyNecessity` succeeds under the default lakefile (`-M4500`), about 2,400 lines, with narrow imports.
- The six audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.Erdos177EntropyNecessity` with those theorems required, passes: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, and `CONTENTS.md`, the landing page, the checks page, the verification guide and `HISTORY.md` are updated. The entry is not in the README results table. The README, Markdown, site and script tests and the math check on the changed pages pass locally.
- An agent reviewed the statements adversarially against the written page, without building. It found the definitions faithful, with disclosure and wording fixes that are applied. This is not independent human review.

## Search for existing Lean

Before starting I checked upstream `main`, the open pull requests, `lean/`, `integrations/` and public Lean projects. No Lean proof of this criterion turned up.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
