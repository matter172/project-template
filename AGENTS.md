# Agent rules

For any AI agent working in this repo (Claude Code, Codex, Cursor, Copilot...).
These rules win over any skill, plugin or default habit.
Full rules are in the repo root: `ISSUE_TRACKING.md`, `BRANCH.md`, `COMMIT.md`, `TESTING.md`, `DESIGN.md`, `DOCUMENTATION.md`.

## Before you start
- If `SETUP.md` exists, the project isn't set up yet: finish its checklist first, and never leave a `<...>` placeholder in the files it lists.
- Never edit `template` in `project.yml` or `TEMPLATE_VERSION.md` except when bringing in a template update.
- Work only on an open GitHub issue. No issue, no code: draft one in `.temp/` and ask.
- Read the issue's Acceptance criteria and Tests checklists. That is the scope; nothing more.
- Write the smallest change that meets them.
- Keep `FEATURES.md` (implemented or in progress only) and `STACK.md` (in use only) current in the same PR. Planned work stays in issues.

## Branches and commits
- Never push to `main`. One branch per issue: `type/N-short-name` (`feat/12-log-a-set`).
- The project's branches and tagging are in `project.yml` (rules in `BRANCH.md`, `COMMIT.md`). Work lands only in `main`; never commit or open a PR into `staging` or `production`. Merged branches are deleted.
- Conventional Commits: `type(scope): summary`, with `Refs #N` in the body.
- Atomic commits: it builds and the tests pass at each one.
- `fix:` = patch, `feat:` = minor, `feat!:` / `BREAKING CHANGE:` = major. Pick the type honestly; it sets the version.
- Never edit the version or `CHANGELOG.md` by hand. Tags follow the tagging mode in `COMMIT.md` (`vX.Y.Z`, or `{component}-vX.Y.Z` per part); in manifest mode keep each commit to one part.

## Testing
- Every story ships with tests for its acceptance criteria, plus an E2E flow if it has a screen.
- A story with a screen: run its E2E flow locally with automated screen recording on, and attach the recording to the PR. Never commit recordings.
- Every bug fix starts with a failing test. Show it failing, then fix it.
- Run typecheck, lint, unit and integration before saying you're done. Commands are in `TESTING.md`.

## Pull requests
- One PR per branch, using the PR template, with `Closes #N`.
- Never merge, approve or release. A person reviews and merges by hand.

## Issues
- GitHub Issues only, no GitHub Projects.
- Issue types: Feature (epics, stories), Bug, Task (chores, design).
- Epics: UPPERCASE title, type Feature, label `epic`; stories attach as sub-issues. An epic closes on its own when its last sub-issue closes; don't close it by hand.
- Stories: type Feature, label `story`, lowercase user-story title ("as a <user>, i can ..."), with Acceptance criteria and Tests checklists.
- When creating a story, check for blockers and add them with "Blocked by", only those in the same sprint. Check again when a story moves into a sprint.
- Labels: `epic`, `story`, `bug`, `chore`, `design`, and one of `priority: high` / `priority: medium` / `priority: low` on every epic, story and bug. No status or version labels: link the branch/PR; mark blocks with "Blocked by".
- Draft in `.temp/` first. Create, edit or close issues on GitHub only when asked.

## Never commit
- `.temp/` drafts, design PNGs, E2E recordings, secrets or `.env` files.

## Skills
Use them; these rules still win.
- **ponytail:** keep code minimal. Run `/ponytail-review` before opening a PR.
- **mattpocock/skills:** use `tdd` for stories and bug fixes, `diagnosing-bugs` for bugs, `domain-modeling` and `codebase-design` for structure, `code-review` before a PR.
- Where a skill's format differs from these rules (`pr`, `to-tickets`, `implement`, `/ponytail-task-to-pr`), follow these rules.
- Don't use `retro`: this project has no retros.
