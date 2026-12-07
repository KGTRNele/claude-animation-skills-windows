# Validation checklist

Status: experimental. A committed CI workflow is not evidence of a passing run.

- Static: compile Python, parse PowerShell, check Node syntax, run unit tests on Windows, Linux and macOS.
- Windows smoke: install prerequisites, register eleven skills, render graph in a directory with spaces, inspect MP4 and contact sheet.
- Before stable: render all eight quick skills, inspect 2D and WebGL visuals, install optional voice models, generate and align speech, render both full engines, test custom voice, verify plugin installation and Unix regression rendering.

Report actual run URLs and failures. Do not label untested features stable.

## Checkpoint log: 2026-12-03

Maintainer-reported local Claude Code test on Windows 11 Pro, Windows PowerShell 5.1, public main 48236b9: graph render succeeded with unchanged rendering source (H.264, yuv420p, 1080x1920, 30 fps, 4 seconds, exit 0). GSAP and HyperFrames were fetched separately; Python 3.12 was invoked by absolute path. Installer and global skill registration were NOT tested. Browser used by HyperFrames was not established. Other skills and voice remain unverified. Installer issues reported: legacy PowerShell native argument quoting and Microsoft Store Python alias.

## Checkpoints 3.2 and 3.3 (maintainer reports)

On public main ebecbcd, Python discovery and all six unit tests passed; graph rendered in a path containing spaces. Core installer stalled on Playwright Chromium 1148 extraction on Node 26.14.0; cause unproven. No global registrations resulted. Minecraft then rendered with unchanged source: 1080x1920, H.264 High, 30 fps, 120 frames, 4 seconds, 138 seconds build time, no decode errors or black/frozen frames reported. HyperFrames 0.8.34 used its own headless Chrome 152, WebGL via ANGLE/D3D11 (AMD Radeon 780M reported). StaticGuard warned of missing window.__timelines registration; template frames nevertheless advanced correctly. Separate Playwright Chromium was not used. Core installer now separates optional character browser; retest pending.

## Checkpoint 3.4 (2026-12-04, maintainer report)

Public main cb6086f (PR #7), Windows PowerShell 5.1: standard installer completed in 11 seconds, exit 0; no Chromium download. All 11 junction targets and SKILL.md files verified, six unit tests passed, rebuilt node_modules matched backup. Fresh Claude Code session discovery not tested. Optional browser and voice remain unverified. CI on prior main ebecbcd completed successfully (https://github.com/KGTRNele/claude-animation-skills-windows/actions/runs/47229825836); CI for cb6086f was queued at review.

## Checkpoints 3.6 and 3.7 (maintainer reports)

Playwright 1.49.1 browser extraction stalled on Node 26.14.0; timeout terminated the process tree. Isolated Playwright 1.65.2 completed browser installation in 66.2 seconds and passed launch, screenshot, WebGL and Three.js r169 tests. Default headless used software WebGL; D3D11/channel chromium used hardware acceleration on the test machine. PowerShell 5.1 exit-code handling required retaining the process handle. The candidate dependency upgrade is pending verified npm lockfile import; full character renders and voice remain untested.

The maintainer supplied the npm-generated manifest and lockfile for Playwright 1.65.2; these are now incorporated. Integrated browser install, exit-code handling, core regression and both character engines remain to be validated after the dependency change.

## Checkpoint 3.8 (2026-12-04, maintainer report)

Public main 76597b3: npm ci succeeded in 12.7 s; Playwright and playwright-core 1.65.2. Windows PowerShell 5.1 browser installer exited 0 in 51.4 s with no leftover locks or processes. Negative tests correctly reported child exit 3 and terminated timed-out process trees. Headless Chromium 159 screenshot and WebGL 2 passed; default headless used SwiftShader, D3D11 used AMD Radeon 780M. All 11 junctions intact, six unit tests passed, graph and Minecraft regression renders passed with matching contact sheets. Known limitation on this machine: full Chrome for Testing 159.0.8154.6 fails from production browser cache with Windows side-by-side assembly error (Playwright spawn UNKNOWN); byte-identical copies elsewhere launch. Cause unconfirmed. Default headless shell works; full character engine renders and voice remain unverified.

## Checkpoint 3.9 (maintainer report)

Native Windows visual-only tests with Playwright 1.65.2 default headless browser and unchanged engine source: seven stick-figure and nine zach-d-films stills passed visual inspection. Stick-figure full silent reel: H.264 High, 1080x1920, 30 fps, 1122 frames, 37.4 seconds, 1173 seconds render time; decode passed. Zach-d-films partial silent reel: H.264 High, 720x1280, 30 fps, 240 frames, 8 seconds, 463 seconds render time; decode passed. The 3D engine used AMD Radeon 780M with existing flags. All 11 registrations remained intact. Known performance issue: stick-figure opening shot (frames 0–113) draws at about 8.5 seconds/frame versus about 50 ms thereafter; whole-canvas blur in template/web/shots.js is implicated by local diagnostics. Experimental GPU flags improved that shot but slowed other frames; no renderer changes applied. Stick-figure output reported yuvj420p rather than requested yuv420p; color compatibility remains to be investigated. Windows FFmpeg glob input was unavailable when assembling diagnostic contact sheets, not in engine execution. Voice, complete make.py pipeline, full 29.5-second 3D reel, full-resolution 3D output with audio and fresh-session discovery remain unverified. Full Chrome launch limitation remains open.

## Checkpoint 3.10 (maintainer report)

Native Windows optional voice setup (`setup.ps1 -Voice -OptionalOnly`) exited 0 in 267 seconds, downloading about 934 MB; Python environment 325 MB, imports and pip check passed. PowerShell download progress was disabled for the session only. Node dependencies and browsers unchanged. Kokoro generated a 6.24-second voiceover in 7.7 seconds; Parakeet recognized all 16 words without a reference script. Existing stick-figure make.py built a new three-shot narrated test in 20.7 seconds (test project content edited, engine source unchanged): H.264 High, 1080x1920, 30 fps, 199 frames, 6.63 seconds, AAC 48 kHz stereo, -14.6 LUFS. Decode passed; all ten caption chunks appeared in order and re-transcribed word timings were within 80 ms with no accumulating drift. Full-range yuvj420p persists. All 11 skill registrations intact. For new scripts remove the copied audio/words_ref.json as instructed by SKILL.md. Full-length narrated reel, custom recorded voice, ElevenLabs, audio-only remix, complete 3D narrated pipeline and remaining skill regression tests are pending.

## Checkpoint 3.11 (maintainer report)

All six remaining quick skills rendered sequentially with unchanged source, exit 0, H.264 High, 1080x1920, 30 fps, silent audio-free output and clean decoding. Build time / output duration: minimalistic-graphics 21.7 s / 3.80 s; dan-koe 17.6 s / 3.77 s; map-route 114.7 s / 4.00 s; breakdown 115.5 s / 4.20 s; low-poly 122.3 s / 4.80 s; kurzgesagt 21.0 s / 4.00 s. All contact sheets passed except breakdown's final note crosses the y=1500 safe-area boundary by about one text line using the documented example. Minimalistic graphics decorative orbit slightly crosses safe-area edge. UTF-8 middle dots render correctly; console capture mojibake does not affect output. Black/freeze detector flags were visually confirmed as intentional dark art or slow end hold. Alias zach-3d-films resolves to zach-d-films from both repository and registered junction paths; Windows instructions avoid Bash quoting. All 11 registrations intact. Consolidated status: all eight quick skills and short narrated stick-figure passed end to end; zach-d-films partial silent video passed, alias path verified. Full narrated 3D, fresh-session discovery, Unix comparison and performance fixes remain pending. Evidence is from one Windows machine, not a broad compatibility guarantee.

## Checkpoint 3.12 (maintainer report)

Complete original narrated zach-d-films explainer on native Windows using existing workflow and unchanged engine source. Kokoro produced 7.27 s narration in 14.2 s; final report records 21/21 words recognized and eight caption chunks. Final silent source rendered at 720x1280, 233 frames in 452.7 s, AMD Radeon 780M, exit 0; documented mux/upscale took 5.8 s. Final MP4 H.264 High, 1080x1920 (upscaled), 30 fps, 7.77 s; AAC mono 96 kHz, -16 LUFS; decode passed. All eight captions verified and word timing within 80 ms. Revised cameras placed characters and props inside safe area. Known limitations: rendering about 1.96 s/frame, audio sample rate unspecified in documented mux command, short-clip loudness below -14 target, no dedicated plain outfit. All 11 junctions intact. All ten distinct skills now have native Windows video evidence, including short narrated tests for both character engines; alias path verified separately, not independently invoked. Fresh-session discovery, clean-machine install, full-length narrated reels, Unix regression and optimization remain pending. Results are maintainer-reported on one Windows machine.

## Creative request follow-up and preview audit

Maintainer reported an original 14.4-second stick-figure dance reel with seven scenes, Kokoro narration, captions, procedural 120 BPM music and sound effects. Stills/contact sheet checked; full playback with sound, source diff and fresh-session automatic discovery were not confirmed. Do not count this as independent discovery validation.

At documentation review, main bc1bbb1 Actions run https://github.com/KGTRNele/claude-animation-skills-windows/actions/runs/47846802274 was marked failed overall; Windows render and Windows/Linux static jobs passed, macOS static was cancelled. Earlier main ca2db60 run https://github.com/KGTRNele/claude-animation-skills-windows/actions/runs/47451852385 succeeded. Latest overall CI is not green; review again before tagging. See preview.md for outstanding items.
