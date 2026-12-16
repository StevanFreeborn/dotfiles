# Operations

Notes for working on this repo. Keep it short; the source is the source of truth.

## Layout

- `.chezmoiroot` points chezmoi at `home/`, the chezmoi source tree.
- `packages/`, `scripts/`, `docs/`, and repo tooling stay outside `home/`, so
  they are never applied to the destination.
- `ssh/automation/` holds automation public keys for reference; they are not
  applied to any machine.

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

## SSH keys

- Names follow `<role>_<target>_<alg>`: `id_` identity, `host_` host access,
  `svc_` service, `bot_`/`ci_` automation.
- Managed keys live in `home/dot_ssh/`. Automation keys live in
  `ssh/automation/` and are never applied.
- `ssh_keys` limits both the public keys applied and the private keys fetched
  from Bitwarden. `"all"` means every managed key.
- Private keys are Bitwarden Secure Notes named `SSH Key - <filename>`.
- Retired keys are removed from the source. Local copies can be parked in
  `~/.ssh/retired/` until they are deleted.

To re-import after renaming local keys:

```powershell
$env:PATH += ";$env:LOCALAPPDATA\Microsoft\WinGet\Packages\Bitwarden.CLI_Microsoft.Winget.Source_8wekyb3d8bbwe"
$env:BW_SESSION = bw unlock --raw
pwsh -File scripts/import-ssh-keys-to-bitwarden.ps1 -WhatIf
pwsh -File scripts/import-ssh-keys-to-bitwarden.ps1
```

## Validation

Run these before pushing:

```sh
scripts/check-templates.sh
scripts/check-shell.sh
scripts/check-ssh-keys.sh
pwsh -File scripts/lint-powershell.ps1
```

CI runs the Linux checks. The PowerShell lint runs in the local pre-commit
hook, where `pwsh` and PSScriptAnalyzer are available.

## Recovery

1. Install chezmoi and the Bitwarden CLI.
2. Unlock Bitwarden.
3. `chezmoi init --apply <repo-url>`.

The bootstrap scripts in `scripts/` automate the fresh-machine path.
