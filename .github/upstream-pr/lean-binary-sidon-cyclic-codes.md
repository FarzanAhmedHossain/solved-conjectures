## Summary

Completes the Lean formalization of the [theorem on binary Sidon spaces at half dimension](https://github.com/1337isnot1337/solved-conjectures/tree/925c4a7afb4fe8a18d7a894eddd86b14fc018547/results/binary-sidon-spaces), which settles the binary half-dimensional question of Gluesing-Luerssen, Morrison and Troha ([arXiv:1403.1218v1, p. 12](https://arxiv.org/pdf/1403.1218v1#page=12)). The nonexistence theorem for $`k\ge4`$ was already in Lean. The new module proves its consequences for cyclic codes and the small examples, with no assumed theorem.

Let $`E`$ be a field with $`2^{2k}`$ elements.

- `cyclicCode_iff_spread` and `ncard_spread`: for $`k\ge4`$ the only cyclic code of $`k`$-dimensional binary subspaces of $`E`$ with distance at least $`2k-2`$ is the set of scalar copies of the subfield with $`2^k`$ elements, and it has $`2^k+1`$ members. `isGreatest_ncard_cyclicCode` states this as the largest size.
- `isGreatest_minDist_orbit`: for $`k\ge4`$ the largest minimum distance of a full-length orbit is $`2k-4`$. By `minDist_orbit_quadSpace` it is attained by $`\{u+gu^2:u\in K\}`$, where $`K`$ is the subfield with $`2^k`$ elements and $`g\notin K`$.
- `exists_isSidonSpace_iff`: $`E`$ has a $`k`$-dimensional binary Sidon space if and only if $`k\le3`$. `sidonSpace_two` and `sidonSpace_three` are the examples of the written proof.
- `isSidonSpace_iff`: the definition by products is equivalent to $`\dim(V\cap tV)\le1`$ for all $`t\notin\{0,1\}`$.

The `galoisField_…` theorems state the results for Mathlib's `GaloisField 2 (2 * k)`.

**Differences from the written proof:**

- For the uniqueness of the code, the written proof counts disjoint scalar copies over the field of scalars that preserve a member. The Lean proof shows directly that a member containing $`1`$ is closed under multiplication, so it is the subfield.
- For the small examples, the written proof counts differences of exponents. The Lean proof checks that the sum of two listed exponents determines the pair.

**Not formalized:** the remark on Erdős 44 and the comparison with the literature. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/925c4a7afb4fe8a18d7a894eddd86b14fc018547/results/binary-sidon-spaces/FORMALIZATION.md).

## Checks

- `lake build` of the new module succeeds under the default lakefile (`-M4500`) in about 10 seconds. The imports are narrow, not `import Mathlib`.
- All 12 audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The README entry keeps its rank (81) and changes from 🟡 to ✅. Its status row in `docs/lean-status.md`, CONTENTS, the result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `9e935b7aa5`. The local repository validators pass. `check_github_math.py` is left to CI. Lean PRs append to the same lists, so when several are open, whichever merges later will need a refresh. `results/binary-sidon-spaces/check.py` and a kernel replay of the two modules of this result pass.
- An agent reviewed the formalization adversarially against the written proof and read the whole Lean file. Its findings were two imprecise sentences on the scope page and a blank line at the end of the Lean file; all are corrected here. This is not independent human review.

## Search for existing Lean

Made before writing, partly through the public web pages of the projects.

| Searched | Found | Decision |
| --- | --- | --- |
| Shared package | `BinarySidonSpaces` has the nonexistence theorem. `SpreadPlane` counts spreads of a coordinate space. Nothing on subspace distance, cyclic codes or uniqueness of subfields | the first is imported |
| Pinned Mathlib | no Sidon spaces, subspace codes or spreads, and no statement found that a finite field has at most one subfield of each order. Orbits, dimension formulas and root counts exist | used |
| [PaperLib](https://github.com/google-deepmind/formal-papers) | `SubspaceCode.lean` defines the same subspace distance, `ConstantDimCode.lean` treats constant-dimension codes, and `SubfieldLattice.lean` shows that intermediate fields of a finite field with equal degree are equal. None covers cyclic codes, orbits or Sidon spaces | nothing copied; the distance is a one-line definition |
| [TauCeti](https://github.com/TauCetiProject/TauCeti), [CSLib Frontier](https://github.com/cslib-community/cslib-frontier) and [OpenAI's collection](https://github.com/openai/math), by file or theorem name as far as the lists could be read | nothing on Sidon spaces, subspace codes or spreads | |
| Formalized papers by arXiv number, GitHub repository search and web search | no Lean proof of the target | |
| `integrations/prove2me` and `integrations/mission-proofs` | no mission for this result | |

No external code is copied.

Duplicate check: upstream `main`, `research` and the open PRs contain no other Lean proof of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
