[CmdletBinding()]
param([switch]$Voice)
$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
& (Join-Path $root 'kit/setup.ps1') -Voice:$Voice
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
Write-Host 'Installation finished. Restart Claude Code.'
