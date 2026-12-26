## Summary

Proves in Lean the full theorem of [Cilleruelo's infinite quasi-sum-Sidon question](https://github.com/1337isnot1337/solved-conjectures/tree/e8097769936d70e3af3c95ea4b1f8b1012f6f997/results/cilleruelo-infinite-quasi-sidon): there is a strictly increasing sequence of positive integers $`a_i`$ with $`a_i\le C(i+1)^2`$ whose prefix sumsets satisfy $`\lvert A_N+A_N\rvert/N^2\to1/2`$. The entry had no Lean work before, and the Lean proof assumes no external theorem.

- `CillerueloQuasiSidon.goal_proved : Goal` is the theorem. `Goal` is stated in `PrefixCount.lean`.
- The proof follows the written construction: the counting reduction, role-separating codes, planes and simultaneous approximation, transitions between stages, the position and radix schedule, consolidation, one generation step, the cycle theorem, and an explicit construction of the cycle parameters.
- The scope page [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/e8097769936d70e3af3c95ea4b1f8b1012f6f997/results/cilleruelo-infinite-quasi-sidon/FORMALIZATION.md) lists the architecture in order with the key declarations.

**Size.** The change adds about 47,000 lines in 186 Lean files, most of it in `lean/Conjectures/CillerueloQuasiSidon/`. The scope page is the guide to reading it. Reading `PrefixCount.lean` (the statement), `Levels.lean` and `StageCycleData.lean` (the end of the proof) first gives the shape of the argument.

**Two repairs found while formalizing.** Making the intermediate statements precise showed two internal inconsistencies between the formal interfaces of successive steps (a pair of size conditions that could not hold together, and a missing free parameter bounding the next plane). Neither is in the written proof. Both were repaired in the Lean statements and are described on the scope page.

## Checks

- `lake build Conjectures.CillerueloQuasiSidon` succeeds (4163 jobs). `goal_proved` and the construction `cycleData` depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `admit`, `native_decide`, custom axiom, `opaque` or `unsafe`.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list.
- A local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.CillerueloQuasiSidon --require CillerueloQuasiSidon.goal_proved`, passes: strict source with `-DwarningAsError=true`, every owned declaration, and the stock-kernel replay.
- The README entry keeps its rank (94) and changes from ⬜ to ✅, with the Lean count line updated. The result's landing page, `CONTENTS.md`, `docs/lean-status.md`, `docs/lean-status-written.md`, the verification guide and `HISTORY.md` are updated. The README ranking check, the Markdown checks, the site build and site check, and the math check on the changed pages pass locally.
- An agent reviewed the Lean statement adversarially: faithfulness of `Goal`, vacuity of the definitions the proof uses, and forbidden constructs. It found no defect. This is not independent human review, and the written proof itself has had no independent human review.

## Search for existing Lean

Before starting and again before submitting I checked upstream `main`, upstream `research`, and the open and closed pull requests and issues mentioning Cilleruelo or quasi-Sidon sets. No Lean file or open pull request covers this entry.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
