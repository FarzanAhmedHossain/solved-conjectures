This adds a Lean proof of [Theorem 2 on symmetries and small levels](https://github.com/1337isnot1337/solved-conjectures/blob/9cdfc52efbb7a154a38f2edb6cbd26260ceb3565/results/plateaued-apn-exclude-multiplicities/extremes.md#symmetries-and-the-size-of-a-small-level): for a plateaued APN map of `F₂ⁿ` with an affine graph symmetry whose linear part on offsets has no nonzero fixed vector, every exclude multiplicity is at least `(2ⁿ - 1) / (3 (n + 1))`.

```text
theorem PlateauedAPNSymmetry.symmetry_bound_of_equivalence (hA : IsAPN F) (hPl : IsPlateaued F)
    (P : V n ≃ V n) (A B L : V n →ₗ[ZMod 2] V n) (p r : V n) (hP : ∀ x, P x = A x + p)
    (hF : ∀ x, F (P x) = L (F x) + (B x + r)) (hL : Function.Injective L)
    (hfix : ∀ y, L y = y → y = 0) (x : V n) {t : V n} (ht : t ≠ 0) :
    ((2 : ℚ) ^ n - 1) / (3 * (n + 1)) ≤ mu F t x
```

The module also proves the odd-dependency bound and that all smaller multiplicities lie in an affine hyperplane avoiding zero. The multiplicity identities that the written proof cites from Mihaila and Thornburgh are derived from the definitions. Please check `IsAPN`, `IsPlateaued` and `mu` against the intended statements.

The status of the row is **partial**: the extremal, concentration, scalar and quotient results are not formalized, and the open problem remains open. The [formalization scope](https://github.com/1337isnot1337/solved-conjectures/blob/9cdfc52efbb7a154a38f2edb6cbd26260ceb3565/results/plateaued-apn-exclude-multiplicities/FORMALIZATION.md) has details.

**Checks.** `verify_lean_target.py` passes on the module (`propext`, `Classical.choice`, `Quot.sound`; stock-kernel replay), as do the two documentation checks and a local site build. No `sorry`, custom axioms or `native_decide`. I found no existing Lean on any branch, and no open pull request, for this theorem.

**No independent review** of the statements.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01PLRG5fD12c9rmMGyMWjJdS
