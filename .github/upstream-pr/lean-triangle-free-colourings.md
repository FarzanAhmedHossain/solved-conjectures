## Summary

Formalizes [Lambie-Hanson and Soukup’s maximal triangle-free colourings](https://github.com/1337isnot1337/solved-conjectures/blob/ef373d0d341f26dda30aa7c2c759c41ee1b14dae/results/maximal-triangle-free-colourings/README.md) in Lean. Status: partial.

**Proved**

- A maximal triangle-free colouring has at least cov(M) vertices, and there is one with continuum many.
- Under CH there is one on ω₁, with at most three earlier neighbours of each colour at each vertex and no uncountable δ-colouring (Problems 5.3 and 5.4).
- If ℵ₁ < cov(M), every triangle-free colouring on at most ℵ₁ vertices extends (Problem 5.5).
- Under CH two earlier neighbours of each colour suffice for maximality, and one never does.

CH and ℵ₁ < cov(M) are explicit hypotheses. The Sacks model and the consistency statements are not formalized.

The statement map is in [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/ef373d0d341f26dda30aa7c2c759c41ee1b14dae/results/maximal-triangle-free-colourings/FORMALIZATION.md).

## Checks

- `scripts/verify_lean_target.py --root Conjectures.MaximalTriangleFreeColourings`: strict source with warnings as errors, audit of every owned declaration and stock kernel replay passed.
- Only `propext`, `Classical.choice` and `Quot.sound` are used.
- `check_readme_verification.py` and `check_lean_docs.py` passed.
- The full `scripts/verify_lean.sh` package gate and the hosted math rendering check were not run locally.

This branch and #3934 both start from main and both update the Lean count line, `HISTORY.md` and the module lists. Whichever is merged second needs those reconciled, with the count line reading 109 partial and 58 none.

## Search for existing Lean

I searched upstream `lean/` and [topology-by-example](https://github.com/DRMacIver/topology-by-example) for these colouring statements and found no proof (a bounded search).

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01PLRG5fD12c9rmMGyMWjJdS
