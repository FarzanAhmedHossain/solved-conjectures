## Summary

Proves in Lean one component of [Erdős #1011](https://github.com/1337isnot1337/solved-conjectures/tree/4e4ccd086b7e4afaeb727a3747787d1fcfe86ed1/results/erdos-1011): the one-vertex interval of Section 1 of [PROOF.md](https://github.com/1337isnot1337/solved-conjectures/blob/4e4ccd086b7e4afaeb727a3747787d1fcfe86ed1/results/erdos-1011/PROOF.md). The entry had no Lean work before. The status is **partial**.

Here $`h(k)`$ is the least order of a triangle-free graph with chromatic number at least $`k`$, `tau G` is the least number of vertices whose removal leaves a bipartite graph, and $`g(r)`$ is the least `tau G` over triangle-free graphs with chromatic number at least $`r`$.

- `g_mem_interval`: $`h(r-2)\le g(r)\le h(r-2)+1`$ for every $`r\ge3`$.
- `mycielskian_cliqueFree_three` and `mycielskian_chromaticNumber`: the Mycielskian of a triangle-free graph is triangle-free, and the construction raises the chromatic number by exactly one. These two facts are classical and already have public Lean formalizations elsewhere; they are here because the interval needs them and Mathlib does not have them. They should not be read as new.

**What is not covered:** the edge bound on $`M_r(n)`$ in the same section, the part sizes of the bipartite remainder, the six-color threshold, everything from Section 2 on, and every numerical value of $`h`$ or $`g`$. See the new page [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/4e4ccd086b7e4afaeb727a3747787d1fcfe86ed1/results/erdos-1011/FORMALIZATION.md).

## Checks

- `lake build Conjectures.Erdos1011Mycielskian` succeeds under the default lakefile (`-M4500`), about 350 lines, with narrow imports.
- The three audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.Erdos1011Mycielskian` with those theorems required, passes: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `docs/lean-status.md` gets a summary row, and `STATUS_LABEL_SLUGS` in `scripts/build_site.py` gets the matching label. `CONTENTS.md`, the receipt, the landing page, the verification guide and `HISTORY.md` are updated. The entry is not in the README results table. The Markdown checks, the script tests, the site build and site check and the math check on the changed pages pass locally.
- I compared the Lean definitions and the interval with the written section. This has had no independent human review.

## Search for existing Lean

Before starting I checked upstream `main`, the open pull requests, `integrations/mission-proofs`, `integrations/prove2me`, the pinned Mathlib and public Lean projects. No Lean statement of the interval for $`g(r)`$ turned up.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
