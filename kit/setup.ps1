[CmdletBinding()]
param([switch]$Voice)
$ErrorActionPreference = 'Stop'
function Invoke-Checked {
    param([string]$Exe, [string[]]$Arguments)
    & $Exe @Arguments
    if ($LASTEXITCODE -ne 0) { throw "$Exe failed (exit $LASTEXITCODE)" }
}
foreach ($cmd in @('node','npm.cmd','npx.cmd','python','ffmpeg','ffprobe')) {
    if (-not (Get-Command $cmd -ErrorAction SilentlyContinue)) {
        throw "Missing $cmd. Install prerequisites in README, then reopen PowerShell."
    }
}
Invoke-Checked 'node' @('-e','if (+process.versions.node.split(".")[0] < 22) process.exit(1)')
Invoke-Checked 'python' @('-c','import sys; sys.exit(0 if sys.version_info >= (3,12) else 1)')
Push-Location $PSScriptRoot
try {
    Invoke-Checked 'npm.cmd' @('ci','--no-audit','--no-fund')
    Invoke-Checked 'npx.cmd' @('--yes','playwright','install','chromium')
    New-Item -ItemType Directory -Force vendor | Out-Null
    if (-not (Test-Path 'vendor/gsap.min.js')) {
        Invoke-WebRequest -UseBasicParsing -Uri 'https://cdnjs.cloudflare.com/ajax/libs/gsap/3.12.5/gsap.min.js' -OutFile 'vendor/gsap.min.js'
    }
    Invoke-Checked 'npx.cmd' @('--yes','hyperframes@0.8.34','--version')
    if ($Voice) {
        if (-not (Test-Path '.venv/Scripts/python.exe')) { Invoke-Checked 'python' @('-m','venv','.venv') }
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
            Invoke-Checked $py @('-c','import tarfile; t=tarfile.open("models/parakeet.tar.bz2"); t.extractall("models", filter="data")')
            Remove-Item 'models/parakeet.tar.bz2'
        }
    }
} finally { Pop-Location }
