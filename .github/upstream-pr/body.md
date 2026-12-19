## Summary

Partial Lean formalization of [Jeffries’s hypertournament conjecture](results/jeffries-hypertournaments/), README rank 105. Its README emoji changes from ⬜ to 🟡.

**Proved, with no hypotheses:**
- `JeffriesHypertournaments.jeffries_conjecture_6_27`: there is $`g`$ such that for every $`n`$, every $`r\ge2`$ and every family of total preorders on the groups $`S`$ of 2 to $`r`$ players, labels `lab : Fin n → Fin (g r * n!) → ℕ` that are positive and pairwise distinct satisfy $`\mathrm{wins}(S,i)\le\mathrm{wins}(S,j)\iff R_S(i,j)`$ for all such $`S`$.
- `exists_dice_exact`: the exact score formula $`\lvert S\rvert\,\mathrm{wins}(S,i)=F^{\lvert S\rvert}+\lvert S\rvert(\#\{j:\rho_S j\lt\rho_S i\}-\#\{j:\rho_S i\lt\rho_S j\})`$, with the labels of layer $`a`$ in $`[na+1,na+n]`$. Tied prescriptions give equal win counts.
- `exists_dice_rank` and `core_exact`: the strict-order form, and the construction over any finite field (min-wise independent polynomial family, Prouhet balance, Thue–Morse switches).

`wins` counts face tuples in which a player rolls strictly highest; probabilities differ only by the factor $`F^{\lvert S\rvert}`$.

**Not formalized:** the polynomial alternative $`O_r(n^r)`$. The Lean construction indexes Prouhet classes by the whole index set, which gives $`O(n^{r(r-1)})`$ faces in that variant. The factorial budget of the conjecture is met exactly.

## Checks

- `lake build Conjectures.JeffriesHypertournaments` succeeds, and every file compiles with `-DwarningAsError=true`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`, every submodule before its importers; `replay_plan` accepts the replay list. The status row moved to `docs/lean-status.md` as Partial. CONTENTS, the landing page, the audit or review file, the verification guide and HISTORY are updated.
- All local repository validators pass. `check_github_math.py` is left to CI, because the GitHub Markdown API is unreachable here.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head, and none overlaps.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
