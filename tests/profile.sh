#!/bin/sh
set -eu
test -s profile/README.md
for target in semantic-atlas-obsidian semantic-atlas-pwo semantic-atlas-web semantic-atlas-core semantic-atlas-engine semantic-atlas-models semantic-atlas-demo-vault orbit-gizmo; do
  grep -Fq "https://github.com/SemanticAtlas/$target" profile/README.md
done
if grep -Fq 'https://github.com/SemanticAtlas/semantic-atlas)' profile/README.md; then
  echo 'Use the renamed Obsidian repository' >&2
  exit 1
fi
grep -Fq 'https://semanticatlas.github.io/brand/banner.svg' profile/README.md
grep -Fq 'currently empty' profile/README.md
grep -Fq 'not yet published' profile/README.md
printf '%s\n' 'Organization profile checks passed.'
