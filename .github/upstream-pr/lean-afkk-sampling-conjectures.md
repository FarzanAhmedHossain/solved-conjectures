## Summary

Completes the Lean formalization for [Alon–Friedgut–Kalai–Kindler’s random independent-set conjecture](https://github.com/1337isnot1337/solved-conjectures/tree/f78e2740f1d8e0b0679b2a61bd296125de199cb1/results/afkk-random-induced-subgraphs). The existing module proves the graph construction and disproves Conjecture 2.9. A new module covers the rest of the written proof, with no assumed theorem.

- `not_AFKKConjecture28`, `not_AFKKConjecture28_strict` and `not_AFKKConjecture28_binomial`: Conjecture 2.8 is false. The source describes its admissible laws in words, so the class of laws is a parameter. It is disproved for the positively associated laws, for the strictly positively associated laws, and for the binomial law alone. `not_AFKKConjecture28_of_class` covers further classes, and `epsStar_eq_zero` gives $`\varepsilon^\ast(a)=0`$ for all $`a\le 1/8192`$.
- `not_AFKKConjecture51`: Conjecture 5.1 is false. `not_AFKKConjecture51Weak` refutes the weaker form with a cover in place of a partition and $`\lfloor\tau n\rfloor`$ blockers for each part.
- `regular_version`: there are regular graphs of degree half their order, with independence ratio exactly $`1/16384`$ and independence number tending to infinity, for which a uniformly random vertex subset contains a maximum independent set with probability tending to one. The expected unnormalized loss tends to zero.

I compared the Lean definitions with the text of [arXiv:2208.06858v2](https://arxiv.org/abs/2208.06858v2), pages 7 and 16.

**Proof:** as in Sections 4 and 5 of the written proof. The strict case mixes independent sampling with a common coin, and Harris's inequality from Mathlib gives the covariance bound. The switching step that the written proof attributes to Bai, Chang and Yan is proved here.

**Not formalized:** the remark $`\log n_j=O_p(j^2)`$. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/f78e2740f1d8e0b0679b2a61bd296125de199cb1/results/afkk-random-induced-subgraphs/FORMALIZATION.md).

## Checks

- `lake build` of the new module succeeds under the default lakefile (`-M4500`) in about 10 seconds. The imports are narrow, not `import Mathlib`.
- All 15 audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The README entry keeps its rank (66) and changes from 🟡 to ✅. Its status row in `docs/lean-status.md`, CONTENTS, the result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `9e935b7aa5`. The local repository validators pass. The comparison of `check_github_math.py` with GitHub’s renderer passes on the changed scope page; CI repeats it for the other changed pages. Lean PRs append to the same lists, so when several are open, whichever merges later will need a refresh. `verify.py` and a kernel replay of the new module with all its local imports pass.
- An agent reviewed the formalization adversarially against the written proof and read the whole Lean file. It found one sentence on the scope page that was too broad, which is corrected, and no defect in the code. This is not independent human review.

## Search for existing Lean

Made before writing, partly through the public web pages of the projects.

| Searched | Found | Decision |
| --- | --- | --- |
| Shared package | `AFKKRandomInducedSubgraphs` (construction, Conjecture 2.9) and `LocRamProb` (independence of disjoint blocks) | both imported |
| Pinned Mathlib | Harris–Kleitman inequality, independence number, regular graphs; no switching construction | used |
| [Formalization of the source paper](https://github.com/google-deepmind/formal-papers-2022/tree/main/arxiv/2208.06858) (Apache-2.0) | states Conjectures 2.8, 2.9 and 5.1 and proves that 2.8 and 5.1 each imply 2.9; no disproof | the shape of the definitions is followed, with credit; no proof is copied |
| PaperLib, TauCeti, CSLib Frontier, OpenAI's collection, Lean Pool | nothing on these statements in the parts that could be read; several lists are cut off | not used |
| GitHub repository search, web search, first page of the Prove2Me collection | no Lean disproof | |

Since 2.8 and 5.1 imply 2.9, their negations also follow from `not_AFKKConjecture29` and that public formalization, for its definitions. The new module proves them directly, for more readings of 2.8.

Duplicate check: upstream `main`, `research` and the open PRs contain no other Lean proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
