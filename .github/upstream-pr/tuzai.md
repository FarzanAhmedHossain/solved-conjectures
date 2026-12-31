Lean formalization of the gluing theorems in [`results/tuza-conjecture/PROOF.md`](https://github.com/1337isnot1337/solved-conjectures/blob/1186c9535b7f789e23726690727c0b6cdb5eaa1f/results/tuza-conjecture/PROOF.md), which had no Lean. This is **partial**; Tuza's conjecture remains open.

Module: [`lean/Conjectures/TuzaInterfaces.lean`](https://github.com/1337isnot1337/solved-conjectures/blob/1186c9535b7f789e23726690727c0b6cdb5eaa1f/lean/Conjectures/TuzaInterfaces.lean)

Checked:
- the exact packing optimization over disjoint interface sets, and the cover inequality;
- the profile-union certificate, and transfer when the gain equals that bound;
- transfer across at most two edges or across a triangle, closure for edge subgraphs, and the `2ν + 1` bound for three edges;
- the rigid form of a three-edge obstruction, and the example showing the gains need not be submodular.

Not formalized: Edmonds' matroid-union theorem (the submodular case is a hypothesis), the port-forgetting iteration, the private-edge deletion statements, and the two supplements. Details are in [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/1186c9535b7f789e23726690727c0b6cdb5eaa1f/results/tuza-conjecture/FORMALIZATION.md).

Checks run locally: warnings-as-errors build, `scripts/verify_lean_target.py` with stock-kernel replay (only `propext`, `Classical.choice`, `Quot.sound`), README and Lean-document checks. The full `scripts/verify_lean.sh` was not run. No independent review.

Existing Lean was searched in `lean/`, `integrations/` and `research/` on `main` and `research`, and in Mathlib.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01PLRG5fD12c9rmMGyMWjJdS
