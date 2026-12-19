# <Project name>

**Name:** <what the name means, one line>

**Pitch:** <who it's for, what it replaces, what it does. 2 to 3 lines.>

**Type:** <portfolio / client / product>. Client and first user: <name>.

**Template:** <vX.Y.Z of project-template this repo started from>

## Planned features
Full list: <link to the client's feature issue>.
- <feature>
- Later: <features after the MVP>

## Planned stack
- **<Part>:** <framework, database, hosting>

## Layout
```
<project>/                  the repo
├─ README.md                this file: pitch, features, stack, status
├─ AGENTS.md                rules for AI agents (short version of the rule files)
├─ CLAUDE.md                loads AGENTS.md for Claude Code
├─ ISSUE_TRACKING.md        rules: issues, types, labels, sprints
├─ COMMIT.md                rules: branches, commits, PRs, versioning, release
├─ TESTING.md               rules: test levels, tools, CI
├─ DESIGN.md                rules: design file and design stories
├─ DOCUMENTATION.md         rules: which doc holds what
├─ .gitignore               ignores .temp/
├─ .temp/                   drafts of epics, stories, issues (never committed)
├─ .github/                 issue templates, PR template, CI, release
├─ scripts/labels.sh        creates the label set
├─ <design file>            all design work, research included
├─ <source folder>          the code
└─ <test folder>            unit + integration; E2E flows beside it
```

## Status
<YYYY-MM-DD>: <where things stand>.

**Next step:** <issue #N, sprint, branch>.

---

## Using this template
<Delete this section once the project is set up.>

A reusable setup taken from Repcarry. Works for any project with a client (or yourself as client), one repo and a release. The template is the repo's starting structure.

### Apply it (about 1 hour)
1. On GitHub, open the `project-template` repo and press **Use this template** to create the project repo (fresh history). Clone it and set **Template** above to the latest template tag.
2. Fill in this README. Replace every `<...>`.
3. `bash scripts/labels.sh` (needs `gh auth login`).
4. Create milestones `Sprint 1`, `Sprint 2`, ... (1 week each, Monday start).
5. Turn the client's feature list into epics and stories: draft in `.temp/`, then create on GitHub. Attach stories to their epic as sub-issues.
6. Set up the test suite and CI before the first feature: fill in the tools and commands in `TESTING.md` and `.github/workflows/ci.yml`.
7. Agents: install the ponytail and mattpocock/skills plugins, then run `/setup-matt-pocock-skills` once (answers: GitHub Issues, the labels in `scripts/labels.sh`, docs in the repo root). Review ponytail's hooks before trusting them.
8. Set up releases: fill in `.github/workflows/release.yml` (release type, E2E, artifacts) and turn on Settings > Actions > General > "Allow GitHub Actions to create and approve pull requests".

### What changes per project
| Part | Fixed | Changes |
|---|---|---|
| Tracking | GitHub Issues, epics, sub-issues, weekly milestones | Epic areas |
| Git | Branch per issue, Conventional Commits, PR with `Closes #N` | Commit scopes |
| Testing | Unit, integration, E2E, CI blocks merge | Tools (Jest, pytest, Maestro, Playwright...) |
| Design | One file, one page per stage | Tool (Lunacy, Figma) |
| Release | SemVer from commits, release PR, tag `v*`, E2E and artifacts | Release type, store or host |

### Versioning
The template is versioned by hand with git tags (`vX.Y.Z`), not by its own release workflow.
- patch: wording fixes
- minor: a new rule or file
- major: a rule change that breaks an existing project's workflow

Tag each change you are happy with, and add it here under its version. To bring template updates into a project, diff its **Template** tag against the latest one.

The workflows in `.github/workflows` skip their jobs while the repo is a template, so they only run in projects made from it.

### Changelog
#### v0.2.2 (2026-12-19)
- New stories get "Blocked by" links to their blockers in the same sprint.
- Priority labels `priority: high` / `priority: medium` / `priority: low` replace GitHub's Priority field, which personal repos don't have.

#### v0.2.1 (2026-12-19)
- `bug` label restored; bugs carry the Bug type and the `bug` label.

#### v0.2.0 (2026-12-19)
- GitHub issue types used: Feature (epics, stories), Bug, Task (chores, design). Issue templates set the type.
- Labels cut to `epic`, `story`, `chore`, `design`. `bug` replaced by the Bug type; `in progress` and `blocked` dropped (linked branch/PR and "Blocked by" instead).

#### v0.1.0 (2026-12-19)
- Template published as a GitHub template repository, versioned with git tags.
- One repo per project: the template is the repo itself. `repo/` flattened into the root; planning folder and nested repos dropped.
- Stories with a screen run their E2E flow locally with automated screen recording; the recording is attached to the PR.
- `AGENTS.md` and `CLAUDE.md` added; repos use the ponytail and mattpocock/skills plugins.
- Testing rules moved out of `COMMIT.md` into `TESTING.md`, with test levels, tools and commands.
- `v1`/`v2` labels removed; versions come from Conventional Commits via release-please (`release.yml`).
- Retros and `docs/` removed.
- Phases and `docs/plan.md` removed; work runs as agile 1-week sprints.
- `HOW-TO-USE.md` merged into this README.
- Workflow rules moved out of `docs/plan.md` into rule files at the root: `ISSUE_TRACKING.md`, `COMMIT.md`, `DESIGN.md`, `DOCUMENTATION.md`.
