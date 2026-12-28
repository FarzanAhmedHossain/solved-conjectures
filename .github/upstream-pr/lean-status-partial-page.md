## Summary

`docs/lean-status.md` is about to reach the 200 KiB limit that `scripts/check_lean_docs.py` enforces. It has 203,579 bytes on current `main`, the limit is 204,800, and every new Lean proof adds a row. Once it is over the limit, the required `markdown` check fails.

This PR moves the 150 rows for partial proofs to a new page, `docs/lean-status-partial.md`. This follows the existing page for results without a Lean proof. The main page goes down to about 134 KB, and the new page has about 71 KB. No row text or status changes.

## Changes

- `docs/lean-status.md` keeps the complete proofs and all its other sections, and links to the new page.
- `scripts/build_site.py` reads the third page. The "Exact checked scope" link on a result page leads to the page that holds its row.
- A `Partial` row in the first page is still accepted, so an open branch that adds one there still passes this check. A result listed twice is still an error.
- The site tests, the fixture of the agent failure evals and the site documentation are updated.
- One bullet in `AGENTS.md` now says where each kind of row belongs. Please check that wording, since it is a project rule.

## Effect on open pull requests

A branch that adds its row next to a moved row gets a merge conflict in `docs/lean-status.md`. In a trial merge of 27 of my branches, this file conflicted in 15 before the change and in all 27 after it. All 27 already conflicted with `main` in other index files. To resolve it, keep only the row that the branch adds.

## Checks

- The rows of the two pages together are identical to the rows on `main`, compared line by line.
- The README, Markdown, script and site tests pass, and so do the site build and `check_site.py`.
- `tests/agent_failures/test_evals.py` passes. The evals themselves, which run agent sessions, were not run.
- `scripts/check_github_math.py` could not run locally, because it needs a GitHub endpoint that is not available there.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
