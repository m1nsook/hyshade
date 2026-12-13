# HyShade

Vanilla-first shader pack for Minecraft Java Edition, Fabric, Iris and Sodium.

**v0.1.1-alpha — experimental, not in-game validated.** Target: Minecraft 26.3, native 1080p, 70 FPS sustained on RTX 3050 Laptop 4 GB. No measured FPS yet.

## Installation
Download the repository ZIP from Code > Download ZIP. Extract it and move the inner hyshade-main folder (the folder containing shaders/) into .minecraft/shaderpacks. Enable HyShade in Iris. Alternatively, download the packaged shader ZIP from the CI artifact when available.

## Features
- Vanilla sky, sun, moon, stars and fancy block clouds.
- Rain and snow geometry/splashes hidden on supported Iris versions; server weather and vanilla weather lighting still apply.
- Terrain sunlight/shadows, vanilla lightmap and ambient occlusion, warm block-light tint.
- Configurable normal-aware world outlines with bright ridges and dark creases.
- Lightweight material-specific specular response for metals and gems; not a full PBR implementation.
- Native-resolution single final pass and one RGBA8 surface-normal buffer. No volumetrics or ray tracing.
- Performance, Quality (default) and High profiles.

## Validation
See docs/TESTING.md. Actual Iris shader compilation, visual correctness and performance on the target hardware remain unverified. External labPBR, water reflections, bloom and dedicated entity-normal outlines are future milestones.

API reference: https://shaders.properties/current/

## 0.1.1-alpha
Reworked terrain lighting and geometry outlines based on the first Garden screenshot (117 FPS, custom settings). No runtime or performance measurements for this version yet. Delete or reset the old Iris shader option file before comparison. Foliage and crop outlines are suppressed. Full PBR remains unimplemented.
