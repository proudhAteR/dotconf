#!/usr/bin/env bash
set -e

cd "$(dirname "$0")"
if [[ $# -eq 0 ]]; then
    set -- -vR
fi

# Only directories with a .config tree are Stow packages.
packages=()
for config in */.config/; do
    packages+=("${config%/.config/}")
done
stow --ignore='^\.DS_Store$' "$@" "${packages[@]}"
