## Summary

Adds a Lean formalization of the partial result in [`results/caccetta-haggkvist`](https://github.com/1337isnot1337/solved-conjectures/tree/main/results/caccetta-haggkvist) (issue 302).

**Main theorem:** `CaccettaHaggkvistPartial.caccetta_haggkvist_deficient_acyclic`. Let `G : Digraph V` be oriented and r-outregular on $3r$ vertices, with every indegree at least $r-1$. If the vertices of indegree $r-1$ induce an acyclic digraph (no closed walk inside them), then `G` has a directed triangle.

**Extension:** `caccetta_haggkvist_minOutdeg_extension`. This is the weighted version for graphs with positive minimum outdegree and $2\,d^+(v)+d^-(v)\ge |V|-1$, where acyclicity holds on the equality set and outdegrees are monotone along its arcs.

**Dependency.** The written proof uses [Seymour's second-neighbourhood theorem](https://github.com/openai/math/tree/fd4aeeb2ee4fc729c18d98444fed42fd0529eeeb/preprints/A-proof-of-Seymours-second-neighborhood-conjecture-September-23-2026), a cited preprint that is not formalized. Both main theorems take it as the explicit hypothesis `SecondNeighbourhoodTheorem`: every nonempty finite oriented graph has a vertex v with $\lvert N^+(v)\rvert\le\lvert N^{++}(v)\rvert$.

Everything after that hypothesis is proved in Lean:
- `reverseWeighted_of_SNC` derives the weighted reverse second-neighbourhood witness. It uses a blow-up of the digraph and a separation argument on the probability simplex.
- `triangle_of_reverseWeighted` carries out the combinatorial argument of PROOF.md.

So the status row is **Partial**. The cycle-core, abelian and nonabelian layer, local-criterion and cyclic-descent supplements are not formalized.

There is one file, `lean/Conjectures/CaccettaHaggkvistPartial.lean` (664 lines), with narrow imports. It has no `sorry`, custom axioms or `native_decide`. `#print axioms` gives `[propext, Classical.choice, Quot.sound]` for all 4 audited theorems.

## Integration

- Registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` (4 names) and `scripts/verify_lean.sh`.
- Moved the status row from `docs/lean-status-written.md` to `docs/lean-status.md` as **Partial**, and updated that file's prose section for this result.
- Updated the landing page's `Lean status` line, PROOF.md's scope line, `CONTENTS.md`, `docs/verification.md` and `HISTORY.md`. Added `results/caccetta-haggkvist/FORMALIZATION.md`.

## Checks run locally

- `lake build Conjectures.CaccettaHaggkvistPartial` succeeded (2371 jobs) under the default `-M4500`. The file compiles with `-DwarningAsError=true`.
- An adversarial review recompiled the file, audited the axioms and checked the definitions against PROOF.md: orientation, exact second neighbourhoods, directed triangles and induced acyclicity.
- `check_readme_verification.py`, `check_lean_docs.py`, `test_build_site.py`, `build_site.py` + `check_site.py _site`, `test_verify_lean_config.py`, `test_lean_workflow.py`, `plan_accepted_lean.py --self-test` and the scripts unittest suite all passed. `check_github_math.py` could not run locally (no access to GitHub's Markdown API), so it is left to CI.
- Before opening this PR I checked `main` and all open PRs: no other PR adds a Lean development for this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
