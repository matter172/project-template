# Setup

Do this once, when a new project is made from the template. Setup is done only when every box is ticked and the placeholder check prints nothing. Then delete this file.

## Steps
- [ ] **Repo:** on GitHub, open `project-template`, press **Use this template** (fresh history), and clone it. Leave `template` in `project.yml` as it came: it records the template version this project started from.
- [ ] **README:** fill in name, pitch and layout folders. `FEATURES.md` and `STACK.md` start empty: lines are added as work starts. In `FEATURES.md`, pick a layout and delete the other examples. If something isn't known yet, ask the client; never leave a placeholder.
- [ ] **project.yml:** fill in every value: branches (`BRANCH.md`), tags and release type (`COMMIT.md`), design tool (`none` if there is no design work). Manifest: add the two config files and change `release.yml` as `COMMIT.md` shows.
- [ ] **Tests and CI:** if the project has them, fill in the tools and commands in `TESTING.md` and the setup steps in `.github/workflows/ci.yml`, before the first feature.
- [ ] **Release:** fill in `.github/workflows/release.yml` (release type or manifest files, E2E, artifacts) and turn on Settings > Actions > General > "Allow GitHub Actions to create and approve pull requests".
- [ ] **Client feedback:** does a client give feedback on demos? If not, delete `.github/ISSUE_TEMPLATE/feedback.md` (`labels.sh` then skips the `feedback` label).
- [ ] **Licence:** with no `LICENSE` file the code is all rights reserved: others may view a public repo but not reuse it. For open source, add one (`gh repo license view MIT > LICENSE`, or see choosealicense.com). For client work, follow the contract.
- [ ] **GitHub:** `gh auth login`, then `bash scripts/labels.sh` and `gh repo edit --delete-branch-on-merge`.
- [ ] **Sprints:** create milestones `Sprint 1`, `Sprint 2`, ... (1 week each, Monday start).
- [ ] **Backlog:** turn the client's feature list into epics and stories: draft in `.temp/`, then create on GitHub and attach stories to their epic as sub-issues.

## What changes per project
| Part | Fixed | Changes |
|---|---|---|
| Tracking | GitHub Issues, epics, sub-issues, weekly milestones | Epic areas |
| Git | Branch per issue, Conventional Commits, PR with `Closes #N` | Branch flow, commit scopes |
| Testing | Unit, integration, E2E, CI blocks merge | Tools (Jest, pytest, Maestro, Playwright...) |
| Design | One file, one page per stage | Tool (Lunacy, Figma) |
| Release | SemVer from commits, release PR, E2E and artifacts | Tagging mode (`vX.Y.Z` or per part), release type, store or host |

## Check
Run `bash scripts/check-setup.sh` locally; it must print `✓ setup complete`. It fails while any of the template's own placeholders is left in `README.md`, `TESTING.md`, `project.yml` or the workflows, or a `project.yml` value isn't allowed or doesn't match `release.yml`. Your own `<...>` text (a `<name>` example) doesn't count. If the project has CI, `ci.yml` runs it on every PR too; without CI or a release workflow, those parts are skipped.

The `<...>` in the issue templates, PR template, `AGENTS.md` and `ISSUE_TRACKING.md` stay: they are filled in per issue or PR.

## Finish
Delete `SETUP.md`, commit `chore: set up project from template vX.Y.Z` and push. Then protect the branches: `bash scripts/protect-branches.sh` (see `BRANCH.md`; on a free private repo it skips, since GitHub only protects branches there with Pro / Team). From here on, every change goes through a PR.
