#!/usr/bin/env bash
# Render every chezmoi template with a fixture config.
# Init-only templates (.chezmoi.toml.tmpl) are skipped because they use
# prompt functions that only exist during "chezmoi init".
set -euo pipefail

cd "$(dirname "$0")/.."

config=$(mktemp)
trap 'rm -f "$config"' EXIT

cat > "$config" <<'EOF'
[data]
hostname = "ci"
email = "ci@example.com"
name = "CI"
waku_source = "fork"
EOF

failures=0
while IFS= read -r file; do
    case "$file" in
        ./.chezmoi.toml.tmpl) continue ;;
    esac

    if ! chezmoi --config "$config" --config-format toml --source . execute-template < "$file" > /dev/null; then
        echo "FAIL: $file" >&2
        failures=$((failures + 1))
    fi
done < <(find . -name '*.tmpl' -not -path './.git/*' | sort)

if [ "$failures" -gt 0 ]; then
    echo "$failures template(s) failed to render." >&2
    exit 1
fi

echo "All templates rendered."
