# Validation checklist

Status: experimental. A committed CI workflow is not evidence of a passing run.

- Static: compile Python, parse PowerShell, check Node syntax, run unit tests on Windows, Linux and macOS.
- Windows smoke: install prerequisites, register eleven skills, render graph in a directory with spaces, inspect MP4 and contact sheet.
- Before stable: render all eight quick skills, inspect 2D and WebGL visuals, install optional voice models, generate and align speech, render both full engines, test custom voice, verify plugin installation and Unix regression rendering.

Report actual run URLs and failures. Do not label untested features stable.

## Checkpoint log: 2026-12-03

Maintainer-reported local Claude Code test on Windows 11 Pro, Windows PowerShell 5.1, public main 48236b9: graph render succeeded with unchanged rendering source (H.264, yuv420p, 1080x1920, 30 fps, 4 seconds, exit 0). GSAP and HyperFrames were fetched separately; Python 3.12 was invoked by absolute path. Installer and global skill registration were NOT tested. Browser used by HyperFrames was not established. Other skills and voice remain unverified. Installer issues reported: legacy PowerShell native argument quoting and Microsoft Store Python alias.
