## Summary

Proves in Lean the written results on [Hadamard gap series](https://github.com/1337isnot1337/solved-conjectures/tree/c451c2ad09307c97d2cac917f9a974160734052a/results/hadamard-gap-deficiency), which answer Murai's question (Problem 5.71 of Hayman and Lingham).

- A power series in the unit disc with gap ratio q > 1 and unbounded Nevanlinna characteristic has no finite deficient value.
- For r close to 1, the proximity functions m(r, 1/(f−w)) are bounded for all w at once by a constant that depends only on q.
- The same constant bounds the corresponding mean value for absolutely convergent lacunary Fourier series.
- The characteristic equals ½·log⁺ Σ|a_k|² r^(2n_k) up to a constant that depends only on q. So it is unbounded exactly if Σ|a_k|² diverges.

The status is **complete** (✅). No published theorem is assumed. The remarks on earlier work by Murai and Tsuboi and on random signs describe the literature and are not formalized. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/c451c2ad09307c97d2cac917f9a974160734052a/results/hadamard-gap-deficiency/FORMALIZATION.md).

## Definitions

Mathlib defines the characteristic only for functions that are meromorphic in the whole plane. The module defines the versions for the disc from Mathlib's proximity function and divisor.

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.HadamardGapDeficiency` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
