# Native Windows development preview

Use Windows 10/11 x64, PowerShell, Git, Node.js 22 LTS or newer, Python 3.12 or newer (recommended 3.12), and FFmpeg including ffprobe. Claude Code must already be installed. No WSL is intended.

Install prerequisites with winget (review prompts):

    winget install --id Git.Git -e
    winget install --id OpenJS.NodeJS.LTS -e
    winget install --id Python.Python.3.12 -e
    winget install --id Gyan.FFmpeg -e

Reopen PowerShell. Verify node, ffmpeg and ffprobe are on PATH. Python may be found through the py launcher even if the python command opens the Microsoft Store. Set PYTHON to the full executable path if automatic discovery fails.

    git clone https://github.com/KGTRNele/claude-animation-skills-windows.git
    cd claude-animation-skills-windows
    powershell -NoProfile -ExecutionPolicy Bypass -File .\install.ps1

Default setup registers all skills without downloading Playwright Chromium. The eight quick skills use HyperFrames; graph and Minecraft have passed locally. Append -Characters for the separate Playwright browser and -Voice for narration models. Both flags are needed for full explainer setup. Optional failures do not undo core registration. npm ci replaces kit/node_modules; preserve any local customizations first. If the browser installer reports a stale lock, inspect running Playwright processes before removing anything; never delete a lock owned by an active install. The execution policy override is per process, not permanent. Inspect the scripts before running them. The installer never replaces existing skill folders. Remove conflicting registrations manually only after backing them up. Keep the clone in place because skill registrations are directory junctions.

For Windows use the original repository skill folder (resolve junctions) and Python instead of python3. For example:

    $python = & .\kit\resolve-python.ps1
    & $python .\skills\graph\build.py .\example.graph.json

The plugin marketplace route is experimental; use the clone installer first. Native graph and Minecraft renders were reported successful; installer, remaining renders and voice tests are pending. ZIP downloads are supported: extract the complete archive to a permanent folder, then open that folder in Claude Desktop Code (local session). Ask Claude to inspect prerequisites, run install.ps1, verify junction targets and run the tests. Git metadata is not required.

Character browser: Playwright 1.65.2 is pinned. Its isolated installation on Node 26 succeeded; allow about 743 MB for browser components on the tested machine. Default headless WebGL may use software rendering. The integrated installer and full character engines still require retesting. Node.js 22+ remains the project baseline.
