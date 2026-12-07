# Changelog

## Unreleased (Windows development preview)

- Establish Windows-specific public fork identity and plugin namespace.
- Preserve original MIT licence and author attribution.
- Native installer, rendering and voice compatibility remain unverified.

- Add experimental PowerShell installer and dependency setup, Windows junction registration, and portable renderer paths.
- Windows execution remains subject to native integration tests.

- Maintainer-reported native Windows graph render succeeded using unmodified main rendering code at 48236b9.
- Address PowerShell 5.1 native argument quoting and discover Python outside PATH; installer retest pending.

- Record successful native Minecraft render and graph regression test.
- Separate optional Playwright browser setup from core skill registration; native installer retest pending.

- Core Windows installation and 11 skill junction registrations passed maintainer's local retest; fresh-session discovery and optional features remain pending.

- Retain browser installer process handle for Windows PowerShell 5.1 exit-code handling; record isolated Playwright upgrade validation. Dependency upgrade pending verified lockfile.

- Pin Playwright and playwright-core 1.65.2 using the maintainer-supplied npm lockfile; align Unix Node.js minimum with Windows (22+). Integrated tests pending.

- Record successful integrated Playwright 1.65.2 browser installation, timeout and exit-code checks, and graph/Minecraft regression renders. Document machine-specific full Chrome launch failure; default headless works.

- Record successful visual-only character renders on native Windows: full stick-figure reel and partial zach-d-films reel. Document slow opening blur, full-range output pixel format and remaining audio/full-resolution tests.

- Record successful native optional voice installation, Kokoro narration, Parakeet alignment and complete short narrated stick-figure render. Full-length and 3D narrated pipelines, alternative voice workflows and regression tests remain pending.

- Record all eight quick skills passing native Windows video regression tests and verify zach-3d-films alias path. Document breakdown safe-area issue and remaining full narrated 3D and fresh-session discovery tests.

- Record complete short narrated 3D animation validation using the existing engine and documented 720p render/1080p upscale workflow. All ten distinct skills have video evidence on one native Windows machine; alias resolution verified separately.
