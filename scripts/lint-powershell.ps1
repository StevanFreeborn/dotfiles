#requires -Version 7.0
# Parse all PowerShell files and, when available, run PSScriptAnalyzer.
$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $PSScriptRoot
$failed = $false

$files = Get-ChildItem -Path $root -Recurse -Filter *.ps1 -File |
    Where-Object { $_.FullName -notmatch '[\\/]\.git[\\/]' }

foreach ($file in $files) {
    $tokens = $null
    $errors = $null
    [System.Management.Automation.Language.Parser]::ParseFile(
        $file.FullName, [ref]$tokens, [ref]$errors
    ) | Out-Null

    foreach ($error in $errors) {
        Write-Host "$($file.FullName): $error" -ForegroundColor Red
        $failed = $true
    }
}

if (Get-Command Invoke-ScriptAnalyzer -ErrorAction SilentlyContinue) {
    $results = Invoke-ScriptAnalyzer -Path $root -Recurse -Severity Error
    if ($results) {
        $results | Format-Table -AutoSize | Out-String | Write-Host
        $failed = $true
    }
}

if ($failed) {
    exit 1
}

Write-Host "PowerShell files look clean."
