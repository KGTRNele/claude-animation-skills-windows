# Native Windows development preview

Use Windows 10/11 x64, PowerShell, Git, Node.js 22 LTS or newer, Python 3.12 or newer (recommended 3.12), and FFmpeg including ffprobe. Claude Code must already be installed. No WSL is intended.

Install prerequisites with winget (review prompts):

    winget install --id Git.Git -e
    winget install --id OpenJS.NodeJS.LTS -e
    winget install --id Python.Python.3.12 -e
    winget install --id Gyan.FFmpeg -e

Reopen PowerShell. Verify node, python, ffmpeg and ffprobe are on PATH.

    git clone https://github.com/KGTRNele/claude-animation-skills-windows.git
    cd claude-animation-skills-windows
    powershell -NoProfile -ExecutionPolicy Bypass -File .\install.ps1

Optional voice setup: append -Voice. The execution policy override is per process, not permanent. Inspect the scripts before running them. The installer never replaces existing skill folders. Remove conflicting registrations manually only after backing them up. Keep the clone in place because skill registrations are directory junctions.

For Windows use the original repository skill folder (resolve junctions) and Python instead of python3. For example:

    python .\skills\graph\build.py .\example.graph.json

The plugin marketplace route is experimental; use the clone installer first. Native Windows render and voice tests are pending.
