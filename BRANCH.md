# Branches

## Always
- One branch per issue, `type/N-short-name` (`feat/12-log-a-set`), from `main`, merged by PR, then deleted.
- Work and fixes land in `main` first. Never commit or PR into any other long-lived branch.
- release-please tags releases `vX.Y.Z` on `main`. No `develop` or `hotfix/*`.

## Pick a flow
Start with single branch; move up when going live needs a gate. Set it as `release.branches` in `project.yml`.

| Release | Branches | Goes live | For |
|---|---|---|---|
| Single branch | `main` | Each release tag | Myself, or a client with one live site/app. The default. |
| 2 branch | `main` → `production` | `production` moves to a tag when ready | Going live is decided elsewhere (app store review) |
| 3 branch | `main` → `staging` → `production` | `staging`, then `production`, fast-forward to the tag | A client signs off on staging first, or dev / UAT / prod |

Single branch is GitHub Flow; 2 and 3 branch are GitLab Flow.

## Protect branches
At the end of setup (`SETUP.md`): `bash scripts/protect-branches.sh`. It reads the flow from `project.yml`.
- `main`: changes only by PR, CI must pass, no force push or delete. Admins too, so no direct pushes.
- `staging` / `production`: created from `main` if missing; no force push or delete, so they only move forward.
- Needs a public repo, or GitHub Pro / Team for a private one. On a free private repo the script skips with a warning and nothing blocks a push to `main`: the rules still apply, kept by hand. Never push to `main`; every change goes through a PR and waits for CI.

## Go live (2 and 3 branch)
A person moves the branch to a release tag by hand; nothing does it automatically. The push fails unless it is a fast-forward.

```bash
git fetch --tags origin
git push origin vX.Y.Z^{commit}:staging      # 3 branch: staging first, then production after sign-off
git push origin vX.Y.Z^{commit}:production
```

The project's deploy (a host's Git integration, or a workflow `on: push: branches: [production]`) deploys whatever lands on the branch.
