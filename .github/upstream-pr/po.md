This adds a Lean proof of the [strictness theorem for Tallini's bound](https://github.com/1337isnot1337/solved-conjectures/blob/3f929848c8d5113fb09d61a3226a076f72226828/results/tallini-partial-ovoids/tallini-strict.md): for every finite field of odd order `q ≥ 5`, a partial ovoid of `W(3,q)` has at most `q² − q` points (Conjecture 10.4 of Anil Kumar and Prajapati).

```text
theorem PartialOvoidStrictness.ovoidNumber_le
    (odd : Odd (Fintype.card F)) (five : 5 ≤ Fintype.card F) :
    ovoidNumber F ≤ Fintype.card F ^ 2 - Fintype.card F
```

`ovoidNumber` is the definition already in `UnitriangularCliques/Ovoid.lean`, so the statement uses no new notion.

The status of the row is **partial**: the larger and superlinear deficiency bounds, the constructions and the consequence for Conjecture 10.5 are not formalized. The existing `q^(9/8)` deficiency bound in `OddBound.lean` applies to sufficiently large `q` and does not give this one. The [formalization scope](https://github.com/1337isnot1337/solved-conjectures/blob/3f929848c8d5113fb09d61a3226a076f72226828/results/tallini-partial-ovoids/FORMALIZATION.md) lists the steps.

**Checks.** `verify_lean_target.py` passes on the module (`propext`, `Classical.choice`, `Quot.sound`; stock-kernel replay), as do the two documentation checks. No `sorry`, custom axioms or `native_decide`. I found no existing Lean or open pull request for this bound.

**No independent review** of the statements.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01PLRG5fD12c9rmMGyMWjJdS
