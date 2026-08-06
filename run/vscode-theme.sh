#!/usr/bin/env bash

set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
project_root="$(cd -- "${script_dir}/.." && pwd)"
theme_source="${project_root}/src/vscode"
theme_name="Abstractica"
extension_folder="abstractica.abstractica-theme-dev"

editor_name="Visual Studio Code"
default_extensions_dir="${HOME}/.vscode/extensions"
default_user_dir="${XDG_CONFIG_HOME:-${HOME}/.config}/Code/User"

if command -v codium >/dev/null 2>&1 && ! command -v code >/dev/null 2>&1; then
  editor_name="VSCodium"
  default_extensions_dir="${HOME}/.vscode-oss/extensions"
  default_user_dir="${XDG_CONFIG_HOME:-${HOME}/.config}/VSCodium/User"
fi

extensions_dir="${VSCODE_EXTENSIONS_DIR:-${default_extensions_dir}}"
user_dir="${VSCODE_USER_DIR:-${default_user_dir}}"
settings_file="${user_dir}/settings.json"
extension_link="${extensions_dir}/${extension_folder}"

if [[ ! -f "${theme_source}/package.json" ]] ||
  [[ ! -f "${theme_source}/themes/abstractica-color-theme.json" ]]; then
  printf 'Theme files were not found in %s\n' "${theme_source}" >&2
  exit 1
fi

mkdir -p -- "${extensions_dir}"

if [[ -L "${extension_link}" ]]; then
  current_target="$(readlink -- "${extension_link}")"
  if [[ "${current_target}" != "${theme_source}" ]]; then
    printf 'Refusing to replace symlink %s -> %s\n' "${extension_link}" "${current_target}" >&2
    exit 1
  fi
elif [[ -e "${extension_link}" ]]; then
  printf 'Refusing to replace existing path: %s\n' "${extension_link}" >&2
  exit 1
fi

ln -sfn -- "${theme_source}" "${extension_link}"
mkdir -p -- "${user_dir}"

if [[ ! -e "${settings_file}" ]]; then
  printf '{\n  "workbench.colorTheme": "%s"\n}\n' "${theme_name}" >"${settings_file}"
else
  backup_file="${settings_file}.abstractica-backup-$(date +%Y%m%d-%H%M%S)"
  cp -- "${settings_file}" "${backup_file}"

  if grep -q '"workbench\.colorTheme"[[:space:]]*:' "${settings_file}"; then
    THEME_NAME="${theme_name}" perl -0pi -e \
      's/"workbench\.colorTheme"\s*:\s*"[^"]*"/"workbench.colorTheme": "$ENV{THEME_NAME}"/g' \
      "${settings_file}"
  elif grep -Eq '^[[:space:]]*\{[[:space:]]*\}[[:space:]]*$' "${settings_file}"; then
    printf '{\n  "workbench.colorTheme": "%s"\n}\n' "${theme_name}" >"${settings_file}"
  elif grep -q '{' "${settings_file}"; then
    THEME_NAME="${theme_name}" perl -0pi -e \
      's/\{/\{\n  "workbench.colorTheme": "$ENV{THEME_NAME}",/' \
      "${settings_file}"
  else
    printf 'Could not update malformed settings file: %s\n' "${settings_file}" >&2
    printf 'The original remains available at: %s\n' "${backup_file}" >&2
    exit 1
  fi

  printf 'Settings backup: %s\n' "${backup_file}"
fi

printf 'Installed theme link: %s -> %s\n' "${extension_link}" "${theme_source}"
printf 'Activated color theme in %s: %s\n' "${editor_name}" "${theme_name}"
printf 'Reload %s with: Developer: Reload Window\n' "${editor_name}"
