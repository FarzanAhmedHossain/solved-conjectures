## Summary

Partial formalization (🟡) of the bound on [similar triangles on a sphere](https://github.com/1337isnot1337/solved-conjectures/tree/76833168add03b535ea947a940809706a5359f86/results/erdos-purdy-spherical-triangles), which concerns a question of Erdős and Purdy (1971). **The upper bound n^(12/7+ε) is not fully proved in Lean.** It is derived from six explicit hypotheses:

- One published theorem: Theorem 1.1 (1) of Fox, Pach, Sheffer, Suk and Zahl on semialgebraic incidences.
- Five steps of the written proof that are not formalized: the structure of the bad curves (Sections 4.3 and 5), the classes of sites (Section 6), two uniform finiteness statements (Section 3), and the polynomial partition step (Sections 6 and 7).

**Proved without hypotheses**

- At most 2n² triangles of one shape among n points on any sphere.
- For every n ≥ 5, a set of n points on the unit sphere with at least n^(4/3)/160 right isosceles triangles.
- In the plane, 9m² points with at least m⁴ equilateral triangles, so the restriction to a sphere matters.
- Separate steps of the written proof: the completion formula and its differential, the linear algebra of Sections 3 and 4, the recursion of Section 7.2 and the cubic argument of Section 8.1.

**Not covered**

- The six hypotheses above, and the formalization goal in `integrations/prove2me/missions/erdos-purdy-spherical-triangles`.
- The question of the sharp exponent, which the written result leaves open.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/76833168add03b535ea947a940809706a5359f86/results/erdos-purdy-spherical-triangles/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ErdosPurdySphericalTriangles` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status-partial.md`, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
