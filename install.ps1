[CmdletBinding()]
param([switch]$Voice, [switch]$Characters)
$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
& (Join-Path $root 'kit/setup.ps1') 
$dest = if ($env:CLAUDE_SKILLS_DIR) { $env:CLAUDE_SKILLS_DIR } else { Join-Path $HOME '.claude/skills' }
New-Item -ItemType Directory -Force -Path $dest | Out-Null
foreach ($skill in Get-ChildItem (Join-Path $root 'skills') -Directory) {
    $target = Join-Path $dest $skill.Name
    if (Test-Path -LiteralPath $target) {
        Write-Warning "Existing skill not replaced: $target. Remove it manually if switching forks."
        continue
    }
    New-Item -ItemType Junction -Path $target -Target $skill.FullName | Out-Null
    Write-Host "Registered /$($skill.Name)"
}
Write-Host 'Core installation and skill registration finished. Restart Claude Code.'
if ($Characters -or $Voice) {
    & (Join-Path $root 'kit/setup.ps1') -Characters:$Characters -Voice:$Voice -OptionalOnly
} else {
    Write-Host 'Character browser and voice models are optional; see docs/windows.md.'
}
