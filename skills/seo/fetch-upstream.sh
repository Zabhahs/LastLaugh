#!/usr/bin/env bash
# Fetches claude-seo (MIT) at the commit this skill was written against, into
# the folder beside this script. Downloads third-party code: read before running.
set -euo pipefail
COMMIT=f599db7
dest="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/claude-seo"
if [ -e "$dest" ]; then echo "already present: $dest (delete it to fetch again)"; exit 0; fi
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
git clone --quiet https://github.com/AgriciDaniel/claude-seo.git "$tmp/claude-seo"
git -C "$tmp/claude-seo" checkout --quiet "$COMMIT"
# Its own instruction files would load as project instructions; its git history is not needed.
rm -rf "$tmp/claude-seo/.git" "$tmp/claude-seo/CLAUDE.md" "$tmp/claude-seo/AGENTS.md"
mv "$tmp/claude-seo" "$dest"
echo "claude-seo @ $COMMIT -> $dest"
