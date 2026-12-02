"""Native Windows stick-figure build; run with the kit voice virtualenv."""
import os
import shutil
import subprocess
import sys
from pathlib import Path
from concurrent.futures import ThreadPoolExecutor

ENGINE = Path(__file__).resolve().parent
KIT = ENGINE.parents[2] / "kit"

def main():
    if len(sys.argv) < 2:
        raise SystemExit("Usage: make.py REEL [keep|kokoro|elevenlabs|voice-file]")
    reel = Path(sys.argv[1]).resolve(strict=True)
    voice = sys.argv[2] if len(sys.argv) > 2 else "keep"
    if voice not in {"keep", "kokoro", "elevenlabs"}:
        voice = str(Path(voice).resolve(strict=True))
    py = KIT / ".venv" / ("Scripts/python.exe" if os.name == "nt" else "bin/python")
    if not py.is_file():
        raise SystemExit("Run kit/setup.ps1 -Voice (Windows) or kit/setup.sh --voice first")
    env = dict(os.environ, NODE_PATH=str(KIT / "node_modules"))
    os.chdir(reel)
    Path("audio").mkdir(exist_ok=True)
    def run(*args, **kwargs):
        subprocess.run([str(x) for x in args], check=True, env=env, **kwargs)
    def ff(*args):
        run("ffmpeg", "-v", "error", "-y", *args)
    if voice == "kokoro" or (voice == "keep" and not Path("audio/vo.wav").exists()):
        if voice == "kokoro" or not Path("audio/vo_kokoro.wav").exists():
            run(py, ENGINE / "tools/tts_kokoro.py")
        shutil.copyfile("audio/vo_kokoro.wav", "audio/vo.wav")
    elif voice == "elevenlabs":
        run(py, ENGINE / "tools/tts_elevenlabs.py", "audio/vo_el.mp3")
        ff("-i", "audio/vo_el.mp3", "-ac", "1", "-ar", "44100", "audio/vo.wav")
    elif voice != "keep":
        ff("-i", voice, "-ac", "1", "-ar", "44100", "audio/vo.wav")
    ff("-i", "audio/vo.wav", "-af", "silenceremove=start_periods=1:start_threshold=-45dB,areverse,silenceremove=start_periods=1:start_threshold=-45dB,areverse", "audio/vo_trim.wav")
    Path("audio/vo_trim.wav").replace("audio/vo.wav")
    run(py, ENGINE / "tools/align.py", "audio/vo.wav")
    run(py, "audio.py")
    if os.getenv("AUDIO_ONLY") != "1" or not Path("silent.mp4").exists():
        shutil.rmtree("seg", ignore_errors=True)
        Path("seg").mkdir()
        n = Path("web/shots.js").read_text(encoding="utf-8").count("SHOTS.push")
        if n < 1:
            raise SystemExit("No shots found")
        workers = max(1, min(n, int(os.getenv("WORKERS", "4"))))
        def render(w):
            ids = ",".join(map(str, range(w, n, workers)))
            with open(f"seg/log{w}.txt", "w", encoding="utf-8") as log:
                run("node", ENGINE / "tools/render.js", "segments", ids, stdout=log, stderr=subprocess.STDOUT)
        with ThreadPoolExecutor(max_workers=workers) as pool:
            list(pool.map(render, range(workers)))
        segments = [Path(f"seg/shot_{i:02d}.mp4") for i in range(n)]
        if not all(p.is_file() for p in segments):
            raise SystemExit("Missing segments; inspect seg/log*.txt")
        Path("seg/list.txt").write_text("".join(f"file '{p.name}'\n" for p in segments), encoding="ascii")
        ff("-f", "concat", "-safe", "1", "-i", "seg/list.txt", "-c", "copy", "silent.mp4")
    part = reel / (reel.name + ".part.mp4")
    ff("-i", "silent.mp4", "-i", "audio/mix.wav", "-map", "0:v", "-map", "1:a", "-c:v", "copy", "-af", "alimiter=limit=0.8:attack=2:release=60,loudnorm=I=-14:TP=-1.5:LRA=9", "-c:a", "aac", "-b:a", "192k", "-ar", "48000", "-shortest", "-movflags", "+faststart", part)
    part.replace(reel / (reel.name + ".mp4"))
    print("Finished:", reel / (reel.name + ".mp4"))

if __name__ == "__main__":
    main()
