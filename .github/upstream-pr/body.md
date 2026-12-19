## Summary

Partial Lean formalization of [Edel–Pott’s APN switching invariant problem](results/inverse-apn-switching/), README rank 122. Its README emoji changes from ⬜ to 🟡.

**Proved, with no hypotheses (Theorem 1 of PROOF.md, for every odd $`n\ge3`$ and $`u\ne0`$ in `GaloisField 2 n`):**
- `InverseAPNSwitching.inverse_switch_isAPN_iff`: $`I+uf`$ is APN if and only if $`f(x)=c+\mathrm{Tr}(Ax+B x^{-1})`$ with $`\mathrm{Tr}(Bu)=0`$.
- `inverse_switch_finrank` and `inverse_switch_card`: the APN switches form an $`\mathbb F_2`$-subspace of dimension $`2n`$, with $`2^{2n}`$ elements.
- `inverse_switch_EA`: each switch equals $`\varphi\circ I+\ell+d`$ for a linear bijection $`\varphi`$, a linear $`\ell`$ and a constant $`d`$, so it is EA equivalent to inversion.

The proof follows the repository argument: the four-point test, additive Hilbert 90, coefficient extraction with Lucas' theorem, and the doubling-orbit recovery.

**Not formalized:** Theorem 2 (the graph-symmetry invariant, which uses Kölsch's Theorem 7) and the scope remarks.

## Checks

- `lake build Conjectures.InverseAPNSwitching` succeeds, and the file compiles with `-DwarningAsError=true`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moved to `docs/lean-status.md` as Partial. CONTENTS, the landing page, the audit or review file, the verification guide and HISTORY are updated.
- All local repository validators pass. `check_github_math.py` is left to CI, because the GitHub Markdown API is unreachable here.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head, and none overlaps.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
