#!/usr/bin/env bash
# ShellCheck the plain shell scripts (templates are checked separately).
set -euo pipefail

cd "$(dirname "$0")/.."

if ! command -v shellcheck > /dev/null 2>&1; then
    echo "shellcheck is not installed." >&2
    exit 1
fi

mapfile -t files < <(git ls-files '*.sh' | grep -v '\.tmpl$' || true)

if [ "${#files[@]}" -eq 0 ]; then
    echo "No plain shell scripts found."
    exit 0
fi

shellcheck "${files[@]}"
