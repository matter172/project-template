# Commits, branches, PRs and releases

## Branches
- Never push to `main`.
- One branch per open issue: `type/N-short-name` (`feat/12-log-a-set`).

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
