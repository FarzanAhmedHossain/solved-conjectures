## Summary

Formalizes the first part of the written result on [non-bent components of quadratic APN maps](https://github.com/1337isnot1337/solved-conjectures/tree/48e48c714e2d57ff63a1c6b19209da819de587a4/results/quadratic-apn-mask-bound). The status is **partial** (🟡), and **the main theorem is not proved**. For a quadratic map F on 2m bits, let N_F be the set of nonzero masks b for which b∘F is not bent.

**Proved, without hypotheses**

- The Walsh square formula, and that b∘F is bent exactly when its polar form has zero radical.
- For APN maps the nonzero vectors are partitioned by the radicals of the nonzero masks.
- The set of masks with nonzero radical, together with 0, has an indicator of degree at most m, and so at least 2^m elements. Hence |N_F| ≥ 2^m − 1 for every quadratic F.
- The two estimates on the sizes of radicals in Section 1, and equation (1) of the matrix argument.

**Not proved**

- The main theorem |N_F| ≥ 2^(−21) m 2^m and the variant with m/log(2m). Both are only stated, as propositions.
- The additive energy estimate, the steps that use the Balog–Szemerédi–Gowers theorem and the theorem of Gowers, Green, Manners and Tao, the matrix lemma apart from its equation (1), and the explicit constant.

No published theorem is assumed. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/48e48c714e2d57ff63a1c6b19209da819de587a4/results/quadratic-apn-mask-bound/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.QuadraticApnMaskBound` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status-partial.md`, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
