# Windows preview notes

## Why I worked on this

I came across Artem Novitckii's animation skills and wanted to use them in my own workflow on Windows. Rather than recreate what he had already built, I wanted to understand what was keeping the existing skills from working natively on my machine and make those changes available to anyone facing the same problem.

The original animation engines, styles and examples are Artem's work. My contribution is the Windows compatibility layer, installation workflow, dependency corrections and validation. Please visit the [original repository](https://github.com/artemnovitckii/claude-animation-skills) and [Artem's website](https://novitckii.com). The original MIT licence and copyright remain intact.

## What has been tested

| Area | Evidence |
|---|---|
| Core installer | Windows PowerShell 5.1; 11/11 junctions registered |
| Quick animations | All eight produced valid MP4s |
| Stick-figure | Full silent example and short narrated original animation |
| Zach-d-films | Partial silent example and short narrated original animation; 720p render upscaled to 1080p |
| Zach-3d-films | Alias path verified; not separately invoked |
| Local narration | Kokoro and Parakeet, word-level captions |
| Creative workflow | Original 14.4-second dance reel with generated music and sound effects, reported by maintainer; full playback with sound and automatic discovery not confirmed |

These are results from one Windows 11 machine, not a promise of compatibility on every PC.

## Known limitations

- Fresh-session automatic skill discovery, clean-machine install, Windows 10, and broader hardware coverage remain unverified.
- Full Chrome for Testing fails with a side-by-side assembly error on the test machine; default headless shell works.
- The opening blur in the stick-figure example is expensive; 3D rendering is also slower on the tested machine than upstream Mac benchmarks.
- The breakdown example's final note crosses the safe-area boundary; minimalistic-graphics decorative orbit slightly crosses the boundary.
- Stick-figure may output full-range yuvj420p. The 3D audio mux can produce 96 kHz audio and miss the loudness target on very short clips.
- HyperFrames is pinned by version but fetched via npx; GSAP is downloaded without a published checksum; voice dependencies are not fully locked. Offline installation is not guaranteed.
- Full-length narrated examples, custom voice workflows, Unix rendering regression, plugin marketplace and ordinary Claude Chat remain unverified.

## Release approach

The proposed first release is v0.1.0 Windows Preview. Performance work and cloud/Chat compatibility are separate follow-up milestones. Before tagging, review the current Actions results and confirm fresh-session discovery where possible. Keep the preview label and report outstanding checks rather than implying stable support.

If you test this on another machine, please share your environment, installation result and any reproducible failures through [GitHub issues](https://github.com/KGTRNele/claude-animation-skills-windows/issues). See [contributing](../CONTRIBUTING.md).
