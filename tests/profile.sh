#!/bin/sh
set -eu
test -s profile/README.md
for target in semantic-atlas semantic-atlas-core semantic-atlas-engine semantic-atlas-models; do
  grep -Fq "https://github.com/SemanticAtlas/$target" profile/README.md
done
grep -Fq 'https://semanticatlas.github.io/brand/banner.svg' profile/README.md
grep -Fq 'planned' profile/README.md
printf '%s\n' 'Organization profile checks passed.'
