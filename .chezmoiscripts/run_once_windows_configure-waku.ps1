#!/usr/bin/env pwsh
# run_once_windows_configure-waku.ps1
# Enables waku sign-in startup tasks and applies the waku desktop wallpaper on Windows.

$ErrorActionPreference = "Continue"

Write-Host "==> Configuring waku..." -ForegroundColor Cyan

if (Get-Command wakuc -ErrorAction SilentlyContinue) {
    wakuc startup enable
} else {
    Write-Warning "wakuc not found on PATH; skipping startup task registration."
}

$wallpaper = Join-Path $env:USERPROFILE ".config\waku\wallpaper.png"
if (Test-Path $wallpaper) {
    Add-Type -TypeDefinition @'
using System.Runtime.InteropServices;
public class WakuWallpaper {
    [DllImport("user32.dll", CharSet = CharSet.Auto)]
    public static extern int SystemParametersInfo(int uAction, int uParam, string lpvParam, int fuWinIni);
}
'@ -ErrorAction SilentlyContinue
    [WakuWallpaper]::SystemParametersInfo(20, 0, $wallpaper, 3) | Out-Null
    Write-Host "  Desktop wallpaper set to $wallpaper" -ForegroundColor Green
}
