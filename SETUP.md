# Setup

Do this once, when a new project is made from the template. Setup is done only when every box is ticked and the placeholder check prints nothing. Then delete this file.

## Steps
- [ ] **Repo:** on GitHub, open `project-template`, press **Use this template** (fresh history), and clone it. Leave `TEMPLATE_VERSION.md` as it came: it records the template version this project started from.
- [ ] **README:** fill in name, pitch, type, client and layout folders. `FEATURES.md` and `STACK.md` start empty: rows are added as work starts. If something isn't known yet, ask the client; never leave a placeholder.
- [ ] **Branch flow:** pick one in `BRANCH.md` and write it on the **This project:** line.
- [ ] **Tests and CI:** fill in the tools and commands in `TESTING.md` and the setup steps in `.github/workflows/ci.yml`, before the first feature.
- [ ] **Tagging mode:** pick single or manifest in `COMMIT.md` and write it on the **This project:** line. Manifest: add the two config files and change `release.yml` as `COMMIT.md` shows.
- [ ] **Release:** fill in `.github/workflows/release.yml` (release type or manifest files, E2E, artifacts) and turn on Settings > Actions > General > "Allow GitHub Actions to create and approve pull requests".
- [ ] **GitHub:** `gh auth login`, then `bash scripts/labels.sh` and `gh repo edit --delete-branch-on-merge`.
- [ ] **Sprints:** create milestones `Sprint 1`, `Sprint 2`, ... (1 week each, Monday start).
- [ ] **Backlog:** turn the client's feature list into epics and stories: draft in `.temp/`, then create on GitHub and attach stories to their epic as sub-issues.
- [ ] **Agents:** install the ponytail and mattpocock/skills plugins, then run `/setup-matt-pocock-skills` once (answers: GitHub Issues, the labels in `scripts/labels.sh`, docs in the repo root). Review ponytail's hooks before trusting them.

## What changes per project
| Part | Fixed | Changes |
|---|---|---|
| Tracking | GitHub Issues, epics, sub-issues, weekly milestones | Epic areas |
| Git | Branch per issue, Conventional Commits, PR with `Closes #N` | Branch flow, commit scopes |
| Testing | Unit, integration, E2E, CI blocks merge | Tools (Jest, pytest, Maestro, Playwright...) |
| Design | One file, one page per stage | Tool (Lunacy, Figma) |
| Release | SemVer from commits, release PR, E2E and artifacts | Tagging mode (`vX.Y.Z` or per part), release type, store or host |

## Placeholder check
Every `<...>` in these files must be replaced with real content. This must print nothing:

```bash
grep -nE '<[^>]+>' README.md BRANCH.md COMMIT.md TESTING.md .github/workflows/*.yml
```

The `<...>` in the issue templates, PR template, `AGENTS.md` and `ISSUE_TRACKING.md` stay: they are filled in per issue or PR.

## Finish
Delete `SETUP.md` and commit: `chore: set up project from template vX.Y.Z`.
