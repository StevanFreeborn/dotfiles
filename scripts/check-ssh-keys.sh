#!/usr/bin/env bash
# Check that every IdentityFile in dot_ssh/config has a managed public key,
# and report keys that no Host block references.
set -euo pipefail

cd "$(dirname "$0")/.."

ssh_dir="home/dot_ssh"
config="$ssh_dir/config"

if [ ! -f "$config" ]; then
    echo "Missing $config" >&2
    exit 1
fi

refs=$(grep -E '^[[:space:]]*IdentityFile' "$config" | awk '{print $2}' |
    sed 's|^~/.ssh/||' | sort -u)

failed=0
for ref in $refs; do
    if [ ! -f "$ssh_dir/$ref.pub" ]; then
        echo "MISSING public key for IdentityFile: $ref" >&2
        failed=1
    fi
done

for pub in "$ssh_dir"/*.pub; do
    [ -f "$pub" ] || continue
    name=$(basename "$pub" .pub)
    if ! grep -qx "$name" <<< "$refs"; then
        echo "UNREFERENCED key: $name"
    fi
done

if [ "$failed" -ne 0 ]; then
    exit 1
fi

echo "SSH key inventory is consistent."
