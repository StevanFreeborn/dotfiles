# SSH key migration

This records the rename from ad-hoc key names to a role-based scheme:

- `id_` - personal identity keys
- `host_` - keys used to reach a host
- `svc_` - service keys
- `bot_` / `ci_` - automation keys, kept in `ssh/automation/` and not applied by chezmoi

## Managed keys

These live in `home/dot_ssh/` and are applied by chezmoi.

| Old name | New name | Type | Fingerprint | Comment |
|---|---|---|---|---|
| `bit_bastion` | `host_bit_bastion_ed25519` | ED25519 | `SHA256:BI6KRLUort/IuRSVqpDB0oEETczsoGRIMm6PIhFReJ0` | `sfree@g9` |
| `ftp_stevanfreeborn_com` | `host_ftp_stevanfreeborn_com_rsa` | RSA | `SHA256:g374i1fEa6pBgY3ItHjbYPlq5yEFetahSEI1xTT/kaI` | `sfree@zenbook` |
| `gitea.freeborn.cloud` | `host_gitea_freeborn_cloud_ed25519` | ED25519 | `SHA256:sN9yu+sx7kybdTsDFEdv8qzn5qQvlyvAMfxAr9ETJCs` | `zenbook` |
| `id_ed25519` | `id_personal_ed25519` | ED25519 | `SHA256:fQ3dRJz9F5QOqzmRDJIJnOwYihczX6kpUuaTs23EF0Y` | `sfree@g9` |
| `legion.freeborn.cloud` | `host_legion_ed25519` | ED25519 | `SHA256:FZDr4flN2anXGy3vtI6hL1zPiTcqCBXfmZHbQotDf5U` | `sfree@g9` |
| `macbookair` | `host_macbookair_ed25519` | ED25519 | `SHA256:ypVFlZ0E0YrKb7PvKrpVjLLKyB9ySCY6PsbmB3YKaL8` | `sfree@zenbook` |
| `macbookpro` | `host_macbookpro_ed25519` | ED25519 | `SHA256:Zoq8wGgWnwodOqNVHysRCcx1+eRBeRAG39qYtilbyV0` | `sfree@zenbook` |
| `myanalytics.stevanfreeborn.com` | `host_myanalytics_ed25519` | ED25519 | `SHA256:Pf8G6+ogBAblL/h9X9trTrvYR6GTDUtJEDlB6omNBNE` | `sfree@g9` |
| `onspring_qa_playwright_reports_render` | `svc_onspring_playwright_rsa` | RSA | `SHA256:kYacTqnujGfggGsPR5nqz/zyGprJ+hktkc1Ch2y5SIk` | `sfree@zenbook` |
| `ssh.freeborn.cloud` | `host_ssh_freeborn_cloud_ed25519` | ED25519 | `SHA256:jgGDMhAHEQea217icZnzP8NgagxJy1x1fzUMEap7NkI` | `sfree@g9` |
| `stevan@freeborn.cloud` | `id_freeborn_ed25519` | ED25519 | `SHA256:euHC9KrkPy9GuSmsElwKaPdhXmAP1S2ZDBxzPlgAfyM` | `stevan@freeborn.cloud` |
| `tangled` | `host_tangled_org_ed25519` | ED25519 | `SHA256:5+wXeazdH2QGWXiT9s6MepLav8ZdneJC1VW3aqqsR0o` | `sfree@zenbook` |
| `truenas` | `host_truenas_ed25519` | ED25519 | `SHA256:EYKqqKSdRFTuoWF9OuK545LZ0jvr2DcCArROX4oi/e0` | `sfree@g9` |
| `zenbook_tinker` | `host_tinker_rsa` | RSA | `SHA256:rEec8mJkK/rhF8xWdb3Bo5LItrstTF96uiHMnT2VdFg` | `sfree@zenbook` |
| `zephyrus` | `host_zephyrus_ed25519` | ED25519 | `SHA256:GloEJmNtTDW1sCw5DWGsZ6drbSnkG2HFxT1CobStpa4` | `sfree@g9` |

> The four keys listed under "Retired keys" appear above for fingerprint
> lookup only; they are no longer applied.

## Automation keys

These moved to `ssh/automation/`. They are reference-only and are not applied to any machine.

| Old name | New name | Type | Fingerprint | Comment |
|---|---|---|---|---|
| `awsinspectorpoc.stevanfreeborn.com_github_actions` | `ci_github_awsinspectorpoc_ed25519` | ED25519 | `SHA256:bbvktR3UqQV6nSDqnEPaW0KzGIWqBLXlniMq3HkWUiU` | `sfree@g9` |
| `blog.stevanfreeborn.com_github_actions` | `ci_github_blog_rsa` | RSA | `SHA256:pktTQrpTRAikgaIdrdIm2PDS+CQdak2TjYWhSzOtNL8` | `sfree@zenbook` |
| `commands_github_actions` | `ci_github_commands_ed25519` | ED25519 | `SHA256:i0UyDHhOlGG3TZzLxuEEGY+ab1xkWL4fWsQ10DQazQE` | `sfree@zenbook` |
| `criminalmindsapi.stevanfreeborn.com_github_actions` | `ci_github_criminalmindsapi_ed25519` | ED25519 | `SHA256:zDq18pVisxkP/MNYGbB+Cv1iwO+S5BB45wSKG+UgcLo` | `sfree@g9` |
| `evidence_generator_github_actions` | `ci_github_evidence_generator_ed25519` | ED25519 | `SHA256:qr3dRwhmkRr9hDfIeMIlEkU1R9L8BctdPztlOiDcFek` | `sfree@g9` |
| `resume.stevanfreeborn.com_github_actions` | `ci_github_resume_ed25519` | ED25519 | `SHA256:2/BaEyEe+o1K7mwSxi9L1CPsQRoagJpD3rM9cE2hww8` | `sfree@g9` |
| `stevanfreeborn.com_github_actions` | `ci_github_stevanfreeborn_com_ed25519` | ED25519 | `SHA256:fIVEXKdvzdK0jtsH3PLqfkvj3vdJkZUYKvzy9QnAxjg` | `sfree@g9` |
| `fiscalos.freeborn.cloud_github_actions` | `ci_github_fiscalos_ed25519` | ED25519 | `SHA256:I5kaI85fyiWTKYt25aOVSjWx6MzjkoG2MzEQBRoefZg` | `sfree@g9` |
| `go-grind.stevanfreeborn.com_github_actions` | `ci_github_go_grind_ed25519` | ED25519 | `SHA256:lw7dN/x6q2nOSoxbYKy6p6jI8bMSUmSGYiIzm5JYS1k` | `sfree@g9` |
| `groundsforsupport.stevanfreeborn.com_github_actions` | `ci_github_groundsforsupport_ed25519` | ED25519 | `SHA256:cY6jGsjl5nAzR7aMVjmVOj7fyLPbXOukY1vcOrffrpY` | `sfree@g9` |
| `links.stevanfreeborn.com_github_actions` | `ci_github_links_ed25519` | ED25519 | `SHA256:hBb0yyxVjcMtb0N7/CsbfPHSs1UaLAaVK8lXH4q2PNw` | `sfree@g9` |
| `onx_graph_github_actions` | `ci_github_onx_graph_rsa` | RSA | `SHA256:B305Y3DcP8zT4vhBeVNAAPVU77d6j4x76Vx8o2B0h6Y` | `sfree@zenbook` |
| `restapiplayground.stevanfreeborn.com_github_actions` | `ci_github_restapiplayground_rsa` | RSA | `SHA256:PzjjwbN4RgHajurnyyCSehrliIPjTZQB1tJvFawPe1E` | `sfree@zenbook` |
| `steves_bot_gitea_actions` | `bot_gitea_steves_ed25519` | ED25519 | `SHA256:3xNdJYlQJA8xVCerrJSR0EY5aEXk1qym6JD8Auv2jso` | `sfree@g9` |
| `steves_bot_github_actions` | `bot_github_steves_ed25519` | ED25519 | `SHA256:vCaf4p5mCh375tcshMr/omuJF6GAu5Hv43CqLoHoVk4` | `sfree@zenbook` |

## Bitwarden changes

The SSH setup scripts fetch items named `SSH Key - <filename>`. For each row above:

- Old item: `SSH Key - <old name>`
- New item: `SSH Key - <new name>`

Use the fingerprint to confirm you are renaming the right item.

Two migration paths:

1. **Rename in place** - rename each Bitwarden item to the new name.
2. **Clean re-import** - rename the private keys in `~/.ssh` first, delete the old
   Bitwarden items, then run the import script. If you re-import without renaming
   the local files, the old names come back.

Do not update Bitwarden until the new names in this repo are approved.

## Retired keys

These keys are no longer managed. They were moved to `~/.ssh/retired/` locally
and their Bitwarden items should be deleted, not renamed or re-imported:

- `SSH Key - bit_bastion`
- `SSH Key - myanalytics.stevanfreeborn.com`
- `SSH Key - ssh.freeborn.cloud`
- `SSH Key - onspring_qa_playwright_reports_render`
- `SSH Key - tanged`
- `SSH Key - tinker`

Delete `~/.ssh/retired/` once you have confirmed nothing still uses them.
