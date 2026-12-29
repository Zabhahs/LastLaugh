#!/usr/bin/env bash
# Fetches, whole and unmodified, the third-party skills the hardware-product addon routes to,
# each pinned to the version this addon was written against, into upstream/ beside this script.
# Downloads third-party code: read before running. Each project keeps its own licence.
set -euo pipefail
BARATI_COMMIT=119b1a946e2ea43784f5d045057b59757a1a7dd1     # BaratiLab/mechanical-engineering-skills (MIT), 33 skills
DOMAIN_COMMIT=f6788b2bdd91d5577d4b2fbaa2b0310ea14ee558     # wonsukchoi/domain-experts
EVAP_SHA256=8e29e31db48f320dd86ac74589a98a12f7485daa67f2efa663447960cb520be2  # evaporion mech-engineer.skill
dest="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/upstream"
mkdir -p "$dest"
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT

fetch_repo() { # name url commit
  if [ -e "$dest/$1" ]; then echo "already present: $dest/$1 (delete it to fetch again)"; return; fi
  git clone --quiet "$2" "$tmp/$1"
  git -C "$tmp/$1" checkout --quiet "$3"
  # Their own instruction files would load as project instructions; git history is not needed.
  rm -rf "$tmp/$1/.git" "$tmp/$1/CLAUDE.md" "$tmp/$1/AGENTS.md"
  mv "$tmp/$1" "$dest/$1"
  echo "$1 @ ${3:0:7} -> $dest/$1"
}
fetch_repo mechanical-engineering-skills https://github.com/BaratiLab/mechanical-engineering-skills.git "$BARATI_COMMIT"
fetch_repo domain-experts https://github.com/wonsukchoi/domain-experts.git "$DOMAIN_COMMIT"

# The Evaporion mech-engineer skill is bundled at skills/mech-engineer/. This only checks that the bundled copy
# still matches the published archive; it installs nothing.
if curl -fsSL -o "$tmp/mech-engineer.skill" https://evaporion.com/research/mech-engineer-skill/mech-engineer.skill; then
  got=$(sha256sum "$tmp/mech-engineer.skill" | cut -d' ' -f1)
  if [ "$got" != "$EVAP_SHA256" ]; then
    echo "mech-engineer.skill has changed upstream (sha256 $got). The bundled copy is the earlier version: read the new one before updating." >&2
  else echo "mech-engineer: bundled copy matches the published archive"; fi
fi
echo "Not fetched (mcpmarket.com refuses automated downloads): Product Engineer Agent, Parametric CAD & Mechanical Design. See SKILL.md."
echo "Python needs per skill are in each skill's own files; the CAD route in this addon needs: python3 -m pip install build123d"
