#!/usr/bin/env bash
# Protects the branches of the flow set in project.yml (release.branches). Safe to rerun.
# main: changes only by PR, CI must pass (if ci.yml exists), no force push or delete, admins included.
# production / staging (2 and 3 branch): created from main if missing; no force push or delete,
#   so they only move forward to a release tag (BRANCH.md).
# Needs a public repo, or GitHub Pro / Team for a private one. On a free private repo it skips
#   with a warning: the rules in BRANCH.md still apply, but GitHub doesn't enforce them.
set -euo pipefail
cd "$(dirname "$0")/.."
command -v gh >/dev/null || { echo "gh CLI not found" >&2; exit 1; }
gh auth status >/dev/null 2>&1 || { echo "Run: gh auth login" >&2; exit 1; }

flow=$(grep -E '^\s*branches:' project.yml | head -1 | sed -E 's/^\s*branches:\s*//; s/\s+#.*$//')
case "$flow" in
  single) extra=() ;;
  2) extra=(production) ;;
  3) extra=(staging production) ;;
  *) echo "Set release.branches in project.yml first (single, 2 or 3)" >&2; exit 1 ;;
esac
repo=$(gh repo view --json nameWithOwner -q .nameWithOwner)

# protect BRANCH JSON: exits the script cleanly if the plan has no branch protection.
protect() {
  local out
  if ! out=$(gh api -X PUT "repos/$repo/branches/$1/protection" --input - 2>&1 <<<"$2"); then
    if grep -qi 'upgrade to github pro' <<<"$out"; then
      echo "! Skipped: branch protection needs a public repo or GitHub Pro / Team for a private one." >&2
      echo "  Nothing blocks a push to main: keep to PR only by hand (BRANCH.md)." >&2
      exit 0
    fi
    echo "$out" >&2; exit 1
  fi
}

checks=null
[ -f .github/workflows/ci.yml ] && checks='{"strict":true,"contexts":["check"]}'
protect main '{"required_status_checks":'"$checks"',"enforce_admins":true,
 "required_pull_request_reviews":{"required_approving_review_count":0},
 "restrictions":null,"allow_force_pushes":false,"allow_deletions":false}'
echo "✓ main"

for b in "${extra[@]}"; do
  if ! gh api "repos/$repo/branches/$b" >/dev/null 2>&1; then
    sha=$(gh api "repos/$repo/git/ref/heads/main" -q .object.sha)
    gh api "repos/$repo/git/refs" -f ref="refs/heads/$b" -f sha="$sha" >/dev/null
  fi
  protect "$b" '{"required_status_checks":null,"enforce_admins":true,"required_pull_request_reviews":null,
 "restrictions":null,"allow_force_pushes":false,"allow_deletions":false}'
  echo "✓ $b"
done
