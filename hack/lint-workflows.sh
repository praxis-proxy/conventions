#!/usr/bin/env bash
set -euo pipefail

# actionlint 1.7.12 only checks local action metadata for ./ references.
# In this checkout, GitHub's $/ references resolve to those same files.
for workflow in .github/workflows/*.yaml .github/workflows/*.yml; do
    [[ -f "$workflow" ]] || continue
    sed -E 's|^([[:blank:]]*(- )?uses:[[:blank:]]+)\$/\.github/actions/|\1./.github/actions/|' "$workflow" \
        | actionlint -stdin-filename "$workflow" -
done
