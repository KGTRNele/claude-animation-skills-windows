# Claude Animation Skills for Windows

> **Windows preview:** All ten distinct animation skills produced video on one native Windows 11 test machine, including short narrated 2D and 3D animations. All eleven registrations were verified, including the alias path. Fresh-session discovery and broader compatibility remain unverified.

## Why this fork exists

I came across [Artem Novitckii's Claude Animation Skills](https://github.com/artemnovitckii/claude-animation-skills) while exploring ways to make animation part of my own creative workflow. I wanted to use the skills on Windows without having to set up WSL.

I didn't see a need to reinvent what was already built. I wanted to understand the system, identify what was stopping it from working on my machine and make the changes needed to get it running. In the process, I figured the work might be useful to someone else facing the same problem.

The original skills, animation engines and examples are Artem's work. My contribution is the Windows port, installation process and compatibility testing. If you find this useful, please also check out [his original repository](https://github.com/artemnovitckii/claude-animation-skills) and [his website](https://novitckii.com).

Anele Gabriel Chinembiri ([KGTRNele](https://github.com/KGTRNele)), Windows fork maintainer.

Skills for Claude Code that make animations for reels, with no footage needed. You type `/map-route home to the gym, 2.8 km` and Claude writes the spec, renders the animation on your own computer and checks it against Instagram's safe area.

![The six skills, one frame each](docs/skills.jpg)

| Skill | What it makes | Try it with |
|---|---|---|
| `/zach-d-films` | **A 3D cartoon "what if" explainer.** Cartoon people, props and effects built in three.js, slow-motion impacts, a red force ripple and captions timed to your voiceover. Comes with a finished 29 s example to build from. | `Could ancient armour stop an arrow?` |
| `/stick-figure` | **A stick-figure explainer reel.** A bright cartoon world, stick people with big faces, whip transitions, 1 to 2 word captions, and music and sound effects made in code. Comes with a finished 37 s example. | `Why did pirates wear eye patches?` |
| `/minimalistic-graphics` | **Black-and-white line art.** Hairline steps rise, one white dot hops up them and gets an orbit at the top, with one quiet line of text. | `Every step feels small until you look back` |
| `/map-route` | **A 3D map route.** A white city, a route that draws itself while the camera follows, a pin drop, an ETA that counts down and a destination card. | `Home to the gym, 2.8 km` |
| `/breakdown` | **A 3D exploded view.** A phone comes apart layer by layer, and every part gets a leader line and a label. | `My phone, every part labelled` |
| `/graph` | **A minimal line graph.** A smooth line draws itself, and one big number counts up with its tip. Black on white, or white on black. | `0 to 100K followers in 9 months` |

See them moving: **[novitckii.com/resources/animation-skills](https://novitckii.com/resources/animation-skills/)**

### 5 animation styles (new)

![The five styles, one frame each: low-poly, minecraft, zach-3d-films, kurzgesagt, dan-koe](docs/five-styles.jpg)

| Skill | What it makes | Try it with |
|---|---|---|
| `/low-poly` | **PS1-era low-poly 3D.** Chunky pixels, wobbly vertices, dithering and small yellow captions. The built-in scene: a dog waits on a station platform, a train comes and goes, and he is still there in the snow. | `The dog who waited at the station for 10 years` |
| `/minecraft` | **A blocky voxel build.** A cottage builds itself block by block on a grassy hill, the chimney slams in and the windows light up. Every texture is drawn in code. | `Build a tiny cottage block by block` |
| `/zach-3d-films` | **The 3D cartoon explainer.** The same engine as `/zach-d-films`, under the name from the reel. | `Could ancient armour stop an arrow?` |
| `/kurzgesagt` | **Flat-vector space.** Glowing planets with a dark crescent, twinkling stars and bright label tags. The built-in scene stacks every planet, to scale, between Earth and the Moon. | `Do all the planets fit between Earth and the Moon?` |
| `/dan-koe` | **Black-and-white line art.** One dot grows into a hairline tree that splits in two at every step, and the tips light up. | `One choice, then the next` |

See them moving: **[novitckii.com/resources/animation-styles](https://novitckii.com/resources/animation-styles/)**

## Install

### Windows (experimental)

For Claude Desktop users, start with the [step-by-step Windows guide](docs/windows.md), including a copyable installation prompt. The tested workflow is local Claude Code on Windows, not ordinary Claude Chat. Install Node.js 22+, Python 3.12 and FFmpeg first; Git is optional for ZIP downloads.

```powershell
git clone https://github.com/KGTRNele/claude-animation-skills-windows.git
cd claude-animation-skills-windows
powershell -NoProfile -ExecutionPolicy Bypass -File .\install.ps1
```

The default installer skips the separate Playwright browser download. Append `-Characters` for the character engines and `-Voice` for local narration and word timing models (both flags for full explainers). Restart Claude Code and try `/graph`. The clone installer is the preferred experimental route; plugin installation is not yet validated.

[Compatibility checks](https://github.com/KGTRNele/claude-animation-skills-windows/actions) | [Validation checklist](docs/testing.md)

| Feature | Windows status |
|---|---|
| Installer and skill registration | Passed locally (11/11 junctions); fresh-session discovery pending |
| Eight quick animation skills | All eight passed locally; breakdown safe-area layout issue noted |
| Full character engines | Both engines passed short narrated video tests; performance and full-length validation pending |
| Voice and captions | Kokoro, Parakeet and short narrated 2D/3D pipelines passed locally |
| Plugin marketplace | Metadata updated, installation unverified |

### macOS / Linux

You need macOS or Linux with **ffmpeg**, **Node.js 22+** and **Python 3.9+**.

```bash
brew install ffmpeg node        # if you don't have them
git clone https://github.com/KGTRNele/claude-animation-skills-windows.git ~/claude-animation-skills-windows
cd ~/claude-animation-skills-windows && ./install.sh
```

`install.sh` links every skill into `~/.claude/skills/` (so they show up as `/graph`, `/map-route` and so on) and runs the one-time setup. The setup installs three.js and Playwright into `kit/node_modules`, fetches GSAP and warms up HyperFrames.

`/stick-figure` and `/zach-d-films` also need a free voice and word timings. They run on your computer, with no API key, and need about 1 GB of models, downloaded once:

```bash
./install.sh --voice
```

To update later, run `git pull && ./install.sh`.

**It's also packaged as a Claude Code plugin.** Run these inside Claude Code:
```
/plugin marketplace add KGTRNele/claude-animation-skills-windows
/plugin install animation-skills-windows@claude-animation-skills-windows
```
Plugin skills are namespaced (`/animation-skills-windows:graph`). The upstream git clone workflow was tested by the original author; this fork has not yet been independently validated.

## Use

Open a local Claude Code workspace and try the following prompts. Fresh-session automatic skill discovery is still awaiting confirmation:

```
/graph 0 to 100K followers in 9 months: 1.2K, 2.1K, 3.4K, 5K, 9K, 24K, 51K, 78K, 100K
/map-route home to the gym, 2.8 km, 9 minutes
/minimalistic-graphics every step feels small until you look back
/breakdown my phone, label it like a joke
/stick-figure why did pirates wear eye patches?
/zach-d-films could ancient armour stop an arrow? (my voiceover is ~/Downloads/vo.m4a)
/low-poly the dog who waited at the station for 10 years
/minecraft build a tiny cottage block by block
/kurzgesagt do all the planets fit between Earth and the Moon?
/dan-koe one choice, then the next
```

**The quick ones** (`/graph`, `/minimalistic-graphics`, `/map-route`, `/breakdown`, `/dan-koe`, `/kurzgesagt`, `/low-poly`, `/minecraft`) work from a small JSON spec. Claude writes `name.graph.json`, runs the skill's `build.py`, and you get `name.graph.mp4` (1080x1920, 30 fps) plus `name.graph.sheet.jpg`, a contact sheet with Instagram's safe area marked. Render times depend on the machine and scene. On the Windows test machine, short 2D builds took roughly 14–22 seconds and short 3D builds roughly 115–138 seconds.

**The two engines** (`/stick-figure`, `/zach-d-films`, also called `/zach-3d-films`) are full explainer reels. Claude copies the example project, writes the script with you, makes or takes the voiceover, times every caption to it, writes the shots in code, checks stills, and renders. Plan on a working session, not one command.

## How it's built

```
skills/<name>/SKILL.md          what Claude follows: steps, the spec, taste rules
skills/<name>/build.py          spec.json -> template.html -> HyperFrames -> mp4   (all the quick skills)
skills/<name>/template.html     the animation (GSAP, or three.js for the 3D ones)
skills/stick-figure/engine/     canvas engine, voice + timing tools, make.sh, and the pirate reel as the template
skills/zach-d-films/engine/     three.js engine (people, props, effects, renderer) and the armour short as the example
kit/anim.py                     shared: fill a template, render, snapshots, contact sheet
kit/words.py                    word timings for a voiceover (Parakeet, on your computer)
kit/setup.sh                    one-time setup
```

To add a quick skill, copy a folder like `skills/graph`, change `template.html` (read the spec from `const SPEC = __SPEC__`) and its `DEFAULTS` in `build.py`, then run `./install.sh` again.


**Known Windows limitation:** One test machine reported a side-by-side assembly error launching full Chrome for Testing 159 from the Playwright cache. Default headless shell works; visible browser and full Chrome channel remain unverified. See [validation notes](docs/testing.md).


**Character rendering performance:** The stick-figure example's opening blur shot was particularly slow in a native Windows test; full silent reel took 19.5 minutes. The 3D engine rendered an 8-second 720p slice in 463 seconds. These are machine-specific observations, not guaranteed render times. See [validation notes](docs/testing.md).

## Preview status and support

See [preview notes](docs/preview.md) for the complete limitations and release scope. If you have tried this on Windows, please report your results through [GitHub issues](https://github.com/KGTRNele/claude-animation-skills-windows/issues). Ordinary Claude Chat and cloud execution are not supported claims for this preview.

## Credits

- [HyperFrames](https://github.com/heygen-com/hyperframes) by HeyGen renders the quick skills.
- [three.js](https://threejs.org) draws the 3D, [GSAP](https://gsap.com) drives the 2D animation and [Playwright](https://playwright.dev) runs the engines' headless Chrome. They are installed at setup, not included here.
- The free voice is [Kokoro](https://github.com/thewh1teagle/kokoro-onnx) and the word timings come from NVIDIA's Parakeet through [sherpa-onnx](https://github.com/k2-fsa/sherpa-onnx). The models are downloaded at setup, not included here.
- The fonts are Inter, Inter Tight, Poppins, JetBrains Mono, Montserrat and Lora, all under the SIL Open Font License.
- `/zach-d-films` is named after the style of short it makes. It isn't affiliated with Zack D. Films.

Originally made by [Artem Novitckii](https://novitckii.com). Windows fork maintained by [KGTRNele](https://github.com/KGTRNele). MIT licensed; original copyright retained.
