## Summary

Partial Lean formalization of [Pikhurko–Yang–Zhu’s augmented pentagon problem](results/turan-augmented-pentagon/), README rank 66. Its README emoji changes from ⬜ to 🟡.

**Proved, with no hypotheses:**
- `TuranAugmentedPentagon.main_theorem`: for all $`n\ge r\ge2`$ there is a family of $`r`$-subsets of `Fin n` with at least $`\binom nr/(728r)`$ members in which the link of every $`(r-2)`$-set is a 2-colourable graph, and which contains no augmentation of any non-bipartite `SimpleGraph`.
- `exists_bipartite_links`: the construction of PROOF.md Sections 2–5. The probabilistic count is done as an exact finite average, with pigeonholing over the residues.

**Not formalized:** the passage to the Turán density, $`\pi(F^{(r)})\ge1/(728r)`$ as $`n\to\infty`$, and the cited upper bound $`1/r`$ from Section 6.

## Checks

- `lake build Conjectures.TuranAugmentedPentagon` succeeds, and the file compiles with `-DwarningAsError=true`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moved to `docs/lean-status.md` as Partial. CONTENTS, the landing page, the audit or review file, the verification guide and HISTORY are updated.
- All local repository validators pass. `check_github_math.py` is left to CI, because the GitHub Markdown API is unreachable here.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head, and none overlaps.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
