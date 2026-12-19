#!/usr/bin/env bash
# Checks the project is fully set up: no placeholders left, project.yml choices valid.
# Usage: bash scripts/check-setup.sh   (exits 1 and lists what's wrong)
cd "$(dirname "$0")/.." || exit 1
fail=0
err() { echo "✗ $*"; fail=1; }
val() { grep -E "^\s*$1:" project.yml | head -1 | sed -E "s/^\s*$1:\s*//; s/\s+#.*$//"; }

left=$(grep -nE '<[^>]+>' README.md TESTING.md project.yml .github/workflows/*.yml 2>/dev/null)
[ -n "$left" ] && err "placeholders left:" && echo "$left" | sed 's/^/    /'

[[ "$(val template)" =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]] || err "template: not a vX.Y.Z tag"
branches=$(val branches); tags=$(val tags); type=$(val type)
[[ "$branches" =~ ^(single|2|3)$ ]] || err "release.branches: '$branches' is not single, 2 or 3"
[[ "$tags" =~ ^(single|manifest)$ ]] || err "release.tags: '$tags' is not single or manifest"
[ -n "$(val design_tool)" ] || err "design_tool: empty"

if [ "$tags" = single ]; then
  grep -qE "release-type:\s*$type\s*$" .github/workflows/release.yml || err "release.yml release-type doesn't match release.type '$type'"
elif [ "$tags" = manifest ]; then
  [ "$type" = manifest ] || err "release.type must be 'manifest' when tags is manifest"
  for f in release-please-config.json .release-please-manifest.json; do [ -f "$f" ] || err "$f missing (see COMMIT.md)"; done
fi

[ "$fail" = 0 ] && echo "✓ setup complete"
exit "$fail"
