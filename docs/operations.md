# Operations

High-level notes for working on this repo. Keep this short; the source is the
source of truth.

## Layout

- `.chezmoiroot` points chezmoi at `home/`, which is the chezmoi source tree.
- `packages/`, `scripts/`, `docs/`, and repo tooling stay outside `home/`, so
  they are never applied to the destination.
- `ssh/automation/` holds automation public keys for reference; they are not
  applied to any machine.
- OS-specific files are gated in `.chezmoiignore`; scripts also guard
  themselves at runtime.

## Per-machine values

Defaults shared by every machine live in `.chezmoidata.toml`. Override any key
locally in `~/.config/chezmoi/chezmoi.toml`:

```toml
[data]
wsl_memory = "8GB"
wsl_processors = 4
ssh_keys = ["id_personal_ed25519", "host_gitea_freeborn_cloud_ed25519"]
```

Do not commit machine-local values into the source tree.

## Secrets

- Private SSH keys are stored in Bitwarden as Secure Notes named
  `SSH Key - <filename>`.
- `ssh_keys` in `.chezmoidata.toml` controls which keys are applied and fetched.
  `"all"` is the default; set a list of key names (without `.pub`) to limit a
  machine.
- Unlock before applying: `export BW_SESSION=$(bw unlock --raw)` or the
  PowerShell equivalent.
- Never commit private keys or tokens. Public keys are fine.

## Validation

Run these before pushing:

```sh
scripts/check-templates.sh
scripts/check-shell.sh
pwsh -File scripts/lint-powershell.ps1
```

CI runs the same checks.

## Recovery

1. Install chezmoi and the Bitwarden CLI.
2. Unlock Bitwarden.
3. `chezmoi init --apply <repo-url>`.

The bootstrap scripts in `scripts/` automate the fresh-machine path.
