# Getting started on Windows

This is a community Windows port of [Artem Novitckii's original animation skills](https://github.com/artemnovitckii/claude-animation-skills). I wanted to make the existing work accessible to people using native Windows without needing WSL.

## 1. Before installing

Use a local Claude Code session on Windows 10/11 x64. Testing so far was on Windows 11 Pro with Windows PowerShell 5.1, Node 26.14.0, Python 3.12.10 and FFmpeg 9.1. Windows 10 and other configurations are not yet validated.

Install Node.js 22+, Python 3.12+ (3.12 recommended), FFmpeg with ffprobe, and Git if you want to clone rather than download a ZIP. Claude Code must already be available. If using winget, review each installation prompt:

```powershell
winget install --id OpenJS.NodeJS.LTS -e
winget install --id Python.Python.3.12 -e
winget install --id Gyan.FFmpeg -e
winget install --id Git.Git -e
```

Reopen Claude Desktop after installing prerequisites. The installer can locate Python via the py launcher even when the python command points to the Microsoft Store alias. If discovery fails, set PYTHON to the actual executable path.

## 2. Install using Claude Desktop

Download the repository ZIP from [GitHub](https://github.com/KGTRNele/claude-animation-skills-windows), or clone it. Extract the entire ZIP into a permanent folder, not a temporary location. Open that folder in a local Claude Code session.

Paste this prompt:

> Inspect the Windows installation instructions in docs/windows.md and the installer scripts. Check my prerequisites and report anything missing. With my approval, install any missing prerequisites, then run install.ps1 in native Windows PowerShell. I want all eleven skills registered. Do not use WSL or replace existing skill registrations. Verify the junction targets, run the compatibility tests and tell me what was installed. Ask before downloading optional character browsers or voice models.

For the complete character animation experience, ask Claude to run the installer with both Characters and Voice flags. Review download approvals. On the tested machine, the optional browser components occupied about 743 MB and voice setup downloaded about 934 MB; disk usage is larger after extraction.

## 3. Manual installation (alternative)

```powershell
git clone https://github.com/KGTRNele/claude-animation-skills-windows.git
cd claude-animation-skills-windows
powershell -NoProfile -ExecutionPolicy Bypass -File .\install.ps1
```

For the complete suite:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\install.ps1 -Characters -Voice
```

The default installer registers all eleven skills and prepares core dependencies. Characters adds the separate Playwright browser; Voice adds Kokoro and Parakeet. Both options are needed for the complete local narrated character workflow. Optional failures do not undo core registration. The execution-policy override applies only to that process.

## 4. Try it

Restart Claude Code. Open a local workspace, look for /graph and try:

> Use the graph skill to animate growth from 10 to 100 customers. Save the MP4 and contact sheet in this workspace.

Then try /stick-figure with a short original script if you installed the optional components. Automatic skill discovery in a fresh unrelated workspace remains an outstanding validation item. If a skill is missing, ask Claude to inspect the registered junctions and restart the session; do not create a replacement renderer.

For a direct diagnostic from the repository root, using an existing valid spec:

```powershell
$python = & .\kit\resolve-python.ps1
& $python .\skills\graph\build.py .\example.graph.json
& $python -m unittest discover -s tests -v
```

## 5. Updating and troubleshooting

- Keep the repository in the same location: the registered skills are junctions pointing to its folders. The installer does not overwrite existing registrations.
- For Git clones, review local changes before pulling updates. For ZIP copies, back up local changes and generated outputs before synchronising source files. npm ci replaces kit/node_modules.
- The optional browser installer has a five-minute timeout. Inspect running processes and cache locks before retrying; never remove a lock owned by an active installation.
- Playwright 1.65.2 resolved the extraction failure observed with 1.49.1. On the test machine, the default headless shell works but full Chrome has an unresolved Windows side-by-side assembly error.
- If setup is slow, inspect the logs and process status before launching duplicate installs or renders.
- Use the contact sheet and watch the finished MP4 with sound before publishing. Rendering times vary substantially.

## 6. Supported environments

The tested route is Claude Desktop's local Code session on Windows. Claude Code terminal and editor integrations, plugin marketplace installation, ordinary Claude Chat, browser/mobile Chat, and cloud execution are not independently validated for this fork. A skill upload does not provide access to the dependencies installed on your laptop. The original Unix workflow is retained but needs full regression testing after the dependency upgrade.

See [testing history](testing.md) and [preview notes](preview.md).
