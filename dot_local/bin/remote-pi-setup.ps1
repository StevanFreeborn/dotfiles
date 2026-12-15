#requires -Version 7.0
<#
.SYNOPSIS
  Reproducible Remote Pi relay + daemon-supervisor setup (Windows).

.DESCRIPTION
  Brings a fresh machine to the same state as this one:
    1. personal relay via Docker Compose (chezmoi-managed compose file)
    2. remote-pi CLI installed globally
    3. daemon supervisor installed as a Scheduled Task
    4. one background Pi daemon registered and started

  Two local patches are applied idempotently because upstream remote-pi
  currently loads its extension twice in daemon mode and its generated Task
  Scheduler launcher does not inherit the WinGet/nvm PATH:
    - rpc_child.js: do not pass -e <extension> (the Pi package loads it)
    - RemotePiSupervisorLauncher.vbs: prepend the directory containing pi

  NOT reproducible by design: phone pairing keys (peers.json), device tokens,
  and auth.json credentials. Pair each phone once with /remote-pi pair.

.PARAMETER DaemonDir
  Folder the background Pi daemon runs in. Defaults to $HOME.

.PARAMETER DaemonName
  Display name for the daemon. Defaults to the folder name.

.PARAMETER RelayPort
  Relay port. Defaults to 3000.

.PARAMETER SkipDaemon
  Install/repair the relay and supervisor but do not register a daemon.

.EXAMPLE
  remote-pi-setup.ps1 -DaemonDir C:\Users\me\Repositories\my-app -DaemonName "my-app"
#>
[CmdletBinding()]
param(
  [string]$DaemonDir = $HOME,
  [string]$DaemonName,
  [int]$RelayPort = 3000,
  [switch]$SkipDaemon
)

$ErrorActionPreference = 'Stop'

function Write-Step([string]$Message)
{
  Write-Host "[remote-pi-setup] $Message"
}

function Test-Command([string]$Name)
{
  return [bool](Get-Command $Name -ErrorAction SilentlyContinue)
}

foreach ($cmd in 'docker', 'tailscale', 'npm', 'pi')
{
  if (-not (Test-Command $cmd))
  {
    throw "Missing prerequisite '$cmd'. Install it and re-run."
  }
}

$composeFile = Join-Path $HOME 'Docker/remote_pi_relay/compose.yml'

if (-not (Test-Path $composeFile))
{
  throw "Compose file not found: $composeFile. Run 'chezmoi apply' first."
}

Write-Step "Starting relay: $composeFile"

docker compose -f $composeFile up -d

if ($LASTEXITCODE -ne 0)
{ throw 'docker compose up failed' 
}

Write-Step 'Installing remote-pi globally'

npm install -g remote-pi --no-audit --no-fund

if ($LASTEXITCODE -ne 0)
{ throw 'npm install -g remote-pi failed' 
}

$globalRoot = (npm root -g).Trim()
$rpcChild = Join-Path $globalRoot 'remote-pi/dist/daemon/rpc_child.js'

if (Test-Path $rpcChild)
{
  $content = Get-Content $rpcChild -Raw

  if ($content -notmatch 'rpcSpawnArgs\(undefined')
  {
    $content = $content.Replace('rpcSpawnArgs(this.opts.extensionPath,', 'rpcSpawnArgs(undefined,')
    Set-Content -Path $rpcChild -Value $content -NoNewline
    Write-Step 'Patched rpc_child.js (single extension load)'
  }
}

$pkgJson = Join-Path $HOME '.pi/agent/npm/node_modules/remote-pi/package.json'

if (Test-Path $pkgJson)
{
  $pkg = Get-Content $pkgJson -Raw | ConvertFrom-Json
  $hostPkgs = '@earendil-works/pi-coding-agent', '@earendil-works/pi-tui', 'typebox'
  $changed = $false

  if (-not $pkg.PSObject.Properties['peerDependencies'])
  {
    $pkg | Add-Member -NotePropertyName peerDependencies -NotePropertyValue ([pscustomobject]@{})
    $changed = $true
  }

  foreach ($h in $hostPkgs)
  {
    if ($pkg.dependencies -and $pkg.dependencies.PSObject.Properties[$h])
    {
      $pkg.dependencies.PSObject.Properties.Remove($h)
      $changed = $true
    }

    if (-not $pkg.peerDependencies.PSObject.Properties[$h])
    {
      $pkg.peerDependencies | Add-Member -NotePropertyName $h -NotePropertyValue '*'
      $changed = $true
    }
  }

  if ($changed)
  {
    $pkg | ConvertTo-Json -Depth 20 | Set-Content -Path $pkgJson
    Write-Step 'Patched remote-pi package manifest (peerDependencies)'
  }
}

$tailDns = (tailscale status --json | ConvertFrom-Json).Self.DNSName.TrimEnd('.')
if (-not $tailDns)
{ throw 'Could not determine the Tailscale DNS name.' 
}
Write-Step "Ensuring Tailscale Serve -> http://127.0.0.1:$RelayPort"
$serveOutput = tailscale serve --bg --set-path /pi-remote-relay "http://127.0.0.1:$RelayPort" 2>&1
if ($LASTEXITCODE -ne 0)
{ throw "tailscale serve failed: $serveOutput (is Serve enabled for this tailnet?)" 
}
$relayUrl = "https://$tailDns/pi-remote-relay"
Write-Step "Setting relay URL: $relayUrl"
remote-pi set-relay $relayUrl

Write-Step 'Installing supervisor Scheduled Task'
remote-pi install

if ($LASTEXITCODE -ne 0)
{ throw 'remote-pi install failed' 
}

$vbs = Join-Path $HOME '.pi/remote/RemotePiSupervisorLauncher.vbs'
$piDir = Split-Path (Get-Command pi).Source -Parent

schtasks /End /TN RemotePiSupervisor 2>$null | Out-Null
Start-Sleep -Seconds 1

if ((Test-Path $vbs) -and -not (Select-String -Path $vbs -Pattern ([regex]::Escape($piDir)) -Quiet))
{
  $v = Get-Content $vbs -Raw
  $inject = "Dim sh`r`nSet sh = CreateObject(`"Wscript.Shell`")`r`n" +
  "sh.Environment(`"PROCESS`")(`"PATH`") = `"$piDir;`" & sh.Environment(`"PROCESS`")(`"PATH`")`r`n"
  $v = $v.Replace('Dim rc', "Dim rc`r`n$inject")
  for ($i = 0; $i -lt 5; $i++)
  {
    try
    { Set-Content -Path $vbs -Value $v -NoNewline; break }
    catch
    { Start-Sleep -Seconds 1 }
  }
  if (-not (Select-String -Path $vbs -Pattern ([regex]::Escape($piDir)) -Quiet))
  { throw "Could not patch launcher PATH into $vbs" 
  }
  Write-Step "Patched supervisor launcher PATH with $piDir"
}

schtasks /Run /TN RemotePiSupervisor 2>$null | Out-Null
Start-Sleep -Seconds 4

if (-not $SkipDaemon)
{
  if (-not $DaemonName)
  { $DaemonName = Split-Path $DaemonDir -Leaf 
  }

  $registered = (remote-pi daemons 2>&1 | Out-String)

  if ($registered -notmatch [regex]::Escape($DaemonDir))
  {
    Write-Step "Registering daemon: $DaemonDir ($DaemonName)"
    remote-pi create $DaemonDir --name $DaemonName
  }

  remote-pi daemon start
  remote-pi daemon status
}

Write-Step 'Done.'
Write-Step 'Pair a phone in a Pi terminal: /remote-pi  then  /remote-pi pair'
Write-Step "Point the phone app at: $relayUrl"
