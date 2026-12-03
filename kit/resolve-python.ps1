# Print one verified Python executable path, or no output.
$ErrorActionPreference = 'Stop'
$candidates = @()
if ($env:PYTHON) { $candidates += $env:PYTHON }
$launcher = Get-Command py.exe -ErrorAction SilentlyContinue
if ($launcher -and $launcher.Source -notlike '*\Microsoft\WindowsApps\*') {
    foreach ($version in @('-3.12','-3')) {
        try {
            $found = & $launcher.Source $version -c 'import sys; print(sys.executable)' 2>$null
            if ($LASTEXITCODE -eq 0 -and $found) { $candidates += [string]($found | Select-Object -Last 1) }
        } catch {}
    }
}
$command = Get-Command python.exe -ErrorAction SilentlyContinue
if ($command) { $candidates += $command.Source }
if ($env:LOCALAPPDATA) {
    $candidates += (Join-Path $env:LOCALAPPDATA 'Programs/Python/Python312/python.exe')
}
foreach ($candidate in $candidates) {
    if (-not $candidate -or $candidate -like '*\Microsoft\WindowsApps\*') { continue }
    if (-not (Test-Path -LiteralPath $candidate -PathType Leaf)) { continue }
    try {
        $result = & $candidate -c 'import sys; assert sys.version_info >= (3,12); print(sys.executable)' 2>$null
        if ($LASTEXITCODE -eq 0 -and $result) { return [string]($result | Select-Object -Last 1) }
    } catch {}
}
Write-Warning 'No usable Python 3.12+ interpreter found. Install Python or set PYTHON to its executable path. The Microsoft Store alias is not supported.'
