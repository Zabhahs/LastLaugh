#!/usr/bin/env bash
# Fetches Hallmark (MIT) and anti-ui-slop (Apache-2.0) at the commits this skill
# was written against, into the folder beside this script.
# Downloads third-party code: read before running.
set -euo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

# fetch <name> <repo url> <commit> <path inside the repo>
fetch() {
  local name="$1" url="$2" commit="$3" sub="$4" dest="$here/$1"
  if [ -e "$dest" ]; then echo "already present: $dest (delete it to fetch again)"; return 0; fi
  git clone --quiet "$url" "$tmp/$name"
  git -C "$tmp/$name" checkout --quiet "$commit"
  # Only the skill folder is kept. It carries its own licence and notice files.
  mv "$tmp/$name/$sub" "$dest"
  echo "$name @ $commit -> $dest"
}

fetch hallmark     https://github.com/Nutlope/hallmark.git 04977e1 skills/hallmark
fetch anti-ui-slop https://github.com/uizze/uizze.git      f313e57 skills/anti-ui-slop
