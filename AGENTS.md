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
- Never push to `main`: PR only, CI must pass. This holds even where GitHub doesn't enforce it (a free private repo has no branch protection). One branch per issue: `type/N-short-name` (`feat/12-log-a-set`).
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
- Epics: UPPERCASE title, type Feature, label `epic`; stories attach as sub-issues. An epic is closed by hand once all its sub-issues are closed; when you close an epic's last sub-issue, say so, and close the epic only when asked.
- Stories: type Feature, label `story`, lowercase user-story title ("as a <user>, i can ..."), with Acceptance criteria and Tests checklists.
- When creating a story, check for blockers and add them with "Blocked by", only those in the same sprint. Check again when a story moves into a sprint.
- Labels: `epic`, `story`, `bug`, `chore`, `design`, `feedback` (if kept), one of `priority: high` / `priority: medium` / `priority: low` on every epic, story and bug, and one of `effort: low` / `effort: medium` / `effort: high` on every story. No status or version labels: link the branch/PR; mark blocks with "Blocked by".
- Use the issue template for each kind (`.github/ISSUE_TEMPLATE`: epic, story, bug, chore, design, feedback). They add `priority: medium` (and `effort: medium` on stories); set the real values.
- If `design_tool` in `project.yml` is `none`, there are no design issues and `DESIGN.md` doesn't apply.
- Draft in `.temp/` first. Create, edit or close issues on GitHub only when asked.

## Never commit
- `.temp/` drafts, design PNGs, E2E recordings, secrets or `.env` files (`.gitignore` covers the usual paths; check `git status` for others).
