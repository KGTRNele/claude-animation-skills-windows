[CmdletBinding()]
param([ValidateRange(30,1800)][int]$TimeoutSeconds = 300)
$ErrorActionPreference = 'Stop'
$node = (Get-Command node.exe -ErrorAction Stop).Source
$cli = Join-Path $PSScriptRoot 'node_modules/playwright/cli.js'
if (-not (Test-Path -LiteralPath $cli)) { throw 'Playwright package missing. Run core setup first.' }
$p = Start-Process -FilePath $node -ArgumentList @(('"' + $cli + '"'),'install','chromium') -WorkingDirectory $PSScriptRoot -NoNewWindow -PassThru
try {
    $null = $p.Handle
    if (-not $p.WaitForExit($TimeoutSeconds * 1000)) {
        & taskkill.exe /PID $p.Id /T /F | Out-Host
        throw "Playwright Chromium installation timed out after $TimeoutSeconds seconds. Core skills remain registered. Check active Playwright processes and browser cache locks before retrying."
    }
    $p.WaitForExit()
    if ($null -eq $p.ExitCode) { throw 'Browser installer exit code unavailable; verify the browser launch before retrying.' }
    if ($p.ExitCode -ne 0) { throw "Playwright Chromium installation failed (exit $($p.ExitCode)). Inspect its output and browser cache locks." }
} finally { $p.Dispose() }
