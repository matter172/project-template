# Commits, PRs and releases

Branches: see [BRANCH.md](BRANCH.md).

## Commits
- Conventional Commits: `type(scope): summary`.
- Atomic: builds and tests pass at each one.
- `Refs #N` in the body.

## Pull requests
- One per branch, with `Closes #N`.
- CI must pass (see [TESTING.md](TESTING.md)), then reviewed and approved by hand before merge.
- Done = merged and issue closed.

## Versioning
- Semantic versioning, decided by commit type:
  - `fix:` → patch (0.3.0 → 0.3.1)
  - `feat:` → minor (0.3.1 → 0.4.0)
  - `feat!:` or a `BREAKING CHANGE:` footer → major
  - `chore:`, `docs:`, `test:`... → no release
- Stay on `0.x` until the MVP is in real use; then add the footer `Release-As: 1.0.0` to a commit.
- Never edit the version or `CHANGELOG.md` by hand.

## Release
- `.github/workflows/release.yml` (release-please) keeps one release PR open with the next version and `CHANGELOG.md`.
- Release when ready by reviewing and merging that PR: it tags `vX.Y.Z` and creates the GitHub Release.
- E2E then runs and attaches artifacts to the Release (see [TESTING.md](TESTING.md)).

## Tagging mode
Pick one at setup and set it as `release.tags` in `project.yml`; change only when the project's parts start shipping separately.

| Mode | Tags | For |
|---|---|---|
| Single | `vX.Y.Z` | One thing ships: one app, site or package. The default. |
| Manifest | `{component}-vX.Y.Z` per part (`api-v1.4.0`, `web-v2.1.0`) | Several parts in one repo that ship on their own schedules (backend and mobile app) |

Manifest mode:
- Each part is a folder with its own version, `CHANGELOG.md`, release PR and GitHub Release.
- A commit belongs to the part whose folder it changes (not its scope). Keep commits to one part.
- Add `release-please-config.json` and `.release-please-manifest.json` at the root, set `release.type: manifest` in `project.yml`, and in `release.yml` replace `release-type` with `config-file` and `manifest-file`:
  ```json
  // release-please-config.json
  { "packages": {
      "apps/api": { "release-type": "node", "component": "api" },
      "apps/web": { "release-type": "node", "component": "web" } } }
  // .release-please-manifest.json
  { "apps/api": "0.1.0", "apps/web": "0.1.0" }
  ```
- Release jobs read per-part outputs (`apps/api--release_created`, `apps/api--tag_name`) instead of `release_created` and `tag_name`.
