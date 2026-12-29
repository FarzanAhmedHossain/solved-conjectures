## Summary

Proves in Lean the written result on [fan blowups of planar graphs](https://github.com/1337isnot1337/solved-conjectures/tree/bf1c720183816f68b76bd379430a4fc351062ef4/results/planar-fan-blowups). It shows that the bound O(√n log²n) of Distel, Dujmović, Joret, Micek, Morin and Wood cannot be improved to O(√n), and it answers the part about fans of a question on graphs without a K₅ minor.

- For every c and every large n there is a planar graph on n vertices that is not contained in a b-blowup of any fan with b ≤ c√n.
- The same with bandwidth: deleting any c√n vertices leaves bandwidth more than c√n.
- The least order of fan blowups for planar graphs on n vertices, divided by √n, tends to infinity.
- Remark 2 of the written proof, on graphs that become unions of paths after a bounded number of deletions.

Planar means that there is a straight-line drawing without crossings. The constructed graphs are also proved to have no K₅ and no K₃,₃ minor, so the main theorems hold for both usual definitions.

The status is **complete** (✅). No published theorem is assumed. The written proof uses a theorem of Vituškin, Ivanov and Mel'nikov on Lipschitz images of a plane set. The Lean proof has a new finite construction in its place.

The upper bound from the literature and Remark 1 are not formalized. The question on outerplanar graphs stays open. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/bf1c720183816f68b76bd379430a4fc351062ef4/results/planar-fan-blowups/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.PlanarFanBlowups` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
