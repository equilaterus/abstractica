#!/usr/bin/env bash

set -euo pipefail

readonly THEME_NAME="Abstractica"
declare -A palette=(
  [keyword]="#DC7C57"
  [string]="#CF8E6D"
  [comment]="#779568"
)

print_color() {
  local token="${1:-keyword}"
  local color="${palette[${token}]:-#AAAEB3}"
  printf '%s: %s\n' "${token}" "${color}"
}

for token in "${!palette[@]}"; do
  print_color "${token}"
done

if [[ "${THEME_NAME}" == "Abstractica" ]]; then
  printf 'Theme ready.\n'
fi
