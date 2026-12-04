[CmdletBinding()]
param([switch]$Voice, [switch]$Characters, [switch]$OptionalOnly)
$ErrorActionPreference = 'Stop'
function Invoke-Checked {
    param([string]$Exe, [string[]]$Arguments)
    & $Exe @Arguments
    if ($LASTEXITCODE -ne 0) { throw "$Exe failed (exit $LASTEXITCODE)" }
}
$missing = @()
foreach ($cmd in @('node','npm.cmd','npx.cmd','ffmpeg','ffprobe')) {
    if (-not (Get-Command $cmd -ErrorAction SilentlyContinue)) { $missing += $cmd }
}
$python = & (Join-Path $PSScriptRoot 'resolve-python.ps1')
if (-not $python) { $missing += 'Python 3.12+ (real interpreter, not Microsoft Store alias)' }
if ($missing.Count) { throw "Missing prerequisites: $($missing -join ', '). See docs/windows.md." }
Invoke-Checked 'node' @('-e','if (parseInt(process.versions.node) < 22) process.exit(1)')
Invoke-Checked 'ffmpeg' @('-version')
Invoke-Checked 'ffprobe' @('-version')
Write-Host "Using Python: $python"
Push-Location $PSScriptRoot
try {
    if (-not $OptionalOnly) {
    Invoke-Checked 'npm.cmd' @('ci','--no-audit','--no-fund')
    New-Item -ItemType Directory -Force vendor | Out-Null
    if (-not (Test-Path 'vendor/gsap.min.js')) {
        Invoke-WebRequest -UseBasicParsing -Uri 'https://cdnjs.cloudflare.com/ajax/libs/gsap/3.12.5/gsap.min.js' -OutFile 'vendor/gsap.min.js'
    }
    Invoke-Checked 'npx.cmd' @('--yes','hyperframes@0.8.34','--version')
    }
    if ($Characters) {
        & (Join-Path $PSScriptRoot 'install-browser.ps1')
    }
    if ($Voice) {
        if (-not (Test-Path '.venv/Scripts/python.exe')) { Invoke-Checked $python @('-m','venv','.venv') }
        $py = Join-Path $PSScriptRoot '.venv/Scripts/python.exe'
        Invoke-Checked $py @('-m','pip','install','numpy','scipy','soundfile','kokoro-onnx','sherpa-onnx')
        New-Item -ItemType Directory -Force models | Out-Null
        foreach ($name in @('kokoro-v1.0.onnx','voices-v1.0.bin')) {
            if (-not (Test-Path "models/$name")) {
                Invoke-WebRequest -UseBasicParsing -Uri "https://github.com/thewh1teagle/kokoro-onnx/releases/download/model-files-v1.0/$name" -OutFile "models/$name.part"
                Move-Item "models/$name.part" "models/$name"
            }
        }
        if (-not (Get-ChildItem models -Directory -Filter 'sherpa-onnx-nemo-parakeet*' | Where-Object { Test-Path (Join-Path $_.FullName 'encoder.int8.onnx') })) {
            Invoke-WebRequest -UseBasicParsing -Uri 'https://github.com/k2-fsa/sherpa-onnx/releases/download/asr-models/sherpa-onnx-nemo-parakeet-tdt-0.6b-v2-int8.tar.bz2' -OutFile 'models/parakeet.tar.bz2'
            Invoke-Checked $py @('-c','import tarfile; t=tarfile.open(''models/parakeet.tar.bz2''); t.extractall(''models'', filter=''data'')')
            Remove-Item 'models/parakeet.tar.bz2'
        }
    }
} finally { Pop-Location }
