This adds a Lean proof of the joint cut profile theorem in [Section 1 of the proof](https://github.com/1337isnot1337/solved-conjectures/blob/b5eea0479af84195aacc86938ba20a21bc21111e/results/stanley-joint-core-reconstruction/PROOF.md): if all core weights of a proper tree are multiples of a common `d` larger than the core order, then the tree's component-size data determine, for every set of core edges, the multiset of (weight, order) of the components.

```text
theorem StanleyCoreProfile.joint_profile (hw : ∀ v, 2 ≤ w v) (hw' : ∀ v, 2 ≤ w' v)
    {d : ℕ} (hd : ∀ v, d ∣ w v) (hcard : Fintype.card V + 1 ≤ d)
    (h : subsetTypes (corona w Q) = subsetTypes (corona w' Q')) :
    coreProfile w Q = coreProfile w' Q'
```

**One cited step.** `subsetTypes` is the multiset of component-size partitions over all edge subsets. That this carries the same information as the chromatic symmetric function of a tree is Stanley's power-sum expansion, which is not formalized here. Please check this against the intended statement.

The status of the row is **partial**: the reconstruction criteria of the later sections are not formalized and the conjecture remains open. The [formalization scope](https://github.com/1337isnot1337/solved-conjectures/blob/b5eea0479af84195aacc86938ba20a21bc21111e/results/stanley-joint-core-reconstruction/FORMALIZATION.md) gives the definitions.

**Checks.** `verify_lean_target.py` passes on the module (`propext`, `Classical.choice`, `Quot.sound`; stock-kernel replay), as do the two documentation checks. No `sorry`, custom axioms or `native_decide`. I found no existing Lean on any branch, and no open pull request, for this theorem.

**No independent review** of the statements.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01PLRG5fD12c9rmMGyMWjJdS
