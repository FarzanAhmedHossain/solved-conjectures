## Summary

Adds a complete Lean formalization of [`results/plateaued-fourier-rank`](https://github.com/1337isnot1337/solved-conjectures/tree/main/results/plateaued-fourier-rank) (rank 66; Carlet's Open problem 3 and the plateaued case of the Khalyavin–Lobanov–Tarannikov question; issue 1644).

The code is the entry module `lean/Conjectures/PlateauedFourierRank.lean` plus 12 submodules under `lean/Conjectures/PlateauedFourierRank/`, about 3,600 lines in namespace `PlateauedFourierRank`. It models `Cube n := Fin n → ZMod 2`. The Walsh sum is an integer sum, and `fourierCoeff f x = walsh f x / 2^n` over ℚ. Ranks are `finrank` of `vectorSpan` (affine) and `Submodule.span` (linear).

- **Sharp inequality:** `affine_rank_add_le`. For every Boolean sign f, every power of two $Q=2^q$ with all $Q\hat f(x)$ integral, and every frequency x, $\dim\mathrm{aff}(\mathrm{supp}\hat f)+\lvert Q\hat f(x)\rvert\le 2Q-1$. This implies the README form with the maximum M. The core is `mainStmt` over an arbitrary finite $\mathbb F_2$-space. `linear_rank_le` gives the linear-span corollary.
- **Plateaued case:** `plateaued_affine_rank_le` and `plateaued_linear_rank_le` give the bounds $2^{m+1}-2$ and $2^{m+1}-1$ for spectra of size $4^m$ with equal magnitudes. `plateaued_sharp` attains both, using the recursive selector sign.
- **Bent families:** `bent_affine_dim_le` says that if every member of $b+A$ is bent on $2m$ bits, then $\dim A\le 2^{m+1}-1$. `bent_affine_dim_sharp` attains it with the triangular Maiorana–McFarland family.
- No `sorry`, custom axioms, `native_decide` or `set_option`s. `#print axioms` gives `[propext, Classical.choice, Quot.sound]` for all 8 main theorems.

## Integration

- Registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` (8 names) and `scripts/verify_lean.sh`.
- README Results entry 66: ⬜ → ✅. The rank and order are unchanged.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as **Complete**. Also updated: the landing page's `Lean status` line (full), `CONTENTS.md`, `docs/verification.md` and `HISTORY.md`. Added `results/plateaued-fourier-rank/FORMALIZATION.md`.
- The two helper `Fintype` instances are `scoped`, so they do not leak into other modules.

## Checks run locally

- `lake build Conjectures.PlateauedFourierRank` succeeded (1857 jobs) under the lakefile's default `-M4500`. All 13 files compile with `-DwarningAsError=true`.
- An adversarial review recompiled the files, audited the axioms and checked faithfulness against PROOF.md. The Lean statements are slightly stronger: they also cover $m=0$, and they hold for every frequency, not only the maximizing one.
- `check_readme_verification.py`, `check_lean_docs.py`, `test_build_site.py`, `build_site.py` + `check_site.py _site`, `test_verify_lean_config.py`, `test_lean_workflow.py`, `plan_accepted_lean.py --self-test` and the scripts unittest suite all passed. `check_github_math.py` could not run locally (no access to GitHub's Markdown API), so it is left to CI.
- Before opening this PR I checked `main` and all open PRs: no other PR adds a Lean development for this result.

The written proof and its review status are unchanged; this adds Lean verification only.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
