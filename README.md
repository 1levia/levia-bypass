# Levia Bypass

Local, zero-dependency **MP4 Quality + FPS Bypass** processor for Node.js (v18+).

Built by **7levia** (`@7levia on tiktok`).

## Features

- **100% local & offline** — zero uploads, zero FFmpeg, zero external npm packages.
- **Lossless video passthrough** — preserves the original video stream, timing, earlier audio, and source sample rate.
- **Drag & drop on Windows** — drop one or multiple `.mp4` files directly onto `drop-here.bat`.
- **Non-destructive** — saves `<filename>_bypass.mp4` next to your original file without overwriting it.

## Requirements

- [Node.js v18+](https://nodejs.org)
- Standard unfragmented `.mp4` input with mono or stereo AAC-LC audio

## Usage

### Windows (Drag & Drop)
1. Download or clone this repository (keep `drop-here.bat` next to the `core/` folder).
2. Drag and drop one or more `.mp4` files onto `drop-here.bat`.
3. Your upload-ready `<filename>_bypass.mp4` appears in the same folder in under a second.

### CLI (Windows / macOS / Linux)
```bash
node core/cli.mjs path/to/video.mp4
```

You can also pass multiple MP4 files at once:
```bash
node core/cli.mjs video1.mp4 video2.mp4
```

## Used In

- [animora-skills](https://github.com/levialavender/animora-skills) — bundled directly into the Animora 2D & 3D AI video production skills.
