# HyShade

Vanilla-first shader pack for Minecraft Java Edition, Fabric, Iris and Sodium.

**v0.2.2-alpha — experimental, not in-game validated.** Target: Minecraft 26.3, native 1080p, 70 FPS sustained on RTX 3050 Laptop 4 GB. Runtime FPS for this version is not measured.

## Installation
Download the repository ZIP from Code > Download ZIP. Extract it and move the inner hyshade-main folder (the folder containing shaders/) into .minecraft/shaderpacks. Enable HyShade in Iris. Alternatively, download the packaged shader ZIP from the CI artifact when available.

## Features
- Vanilla sky, sun, moon, stars and fancy block clouds.
- Rain and snow geometry/splashes hidden on supported Iris versions; server weather and vanilla weather lighting still apply.
- Terrain sunlight/shadows, vanilla lightmap and ambient occlusion, warm block-light tint.
- Configurable normal-aware world outlines with bright ridges and dark creases.
- Lightweight material-specific specular response for metals and gems; not a full PBR implementation.
- Native resolution, HDR scene buffer, normal buffer, contact AO and two quarter-resolution bloom passes. No volumetrics or ray tracing.
- Performance, Quality (default) and High profiles.

## Validation
See docs/TESTING.md. Actual Iris shader compilation, visual correctness and performance on the target hardware remain unverified. External labPBR, full integrated PBR, reflected world geometry and dedicated entity-normal outlines are future milestones.

API reference: https://shaders.properties/current/

## 0.1.1-alpha
Reworked terrain lighting and geometry outlines based on the first Garden screenshot (117 FPS, custom settings). No runtime or performance measurements for this version yet. Delete or reset the old Iris shader option file before comparison. Foliage and crop outlines are suppressed. Full PBR remains unimplemented.

## 0.2.0-alpha
Higher quality target: 2048 shadow map, hardware filtered soft shadows, contact AO, gradient sky, atmospheric distance haze, emissive bloom and animated Fresnel sky reflections on water. Vanilla clouds and weather settings retained. Based on user benchmark screenshots of Complementary High with custom options at 105–120 FPS. This is not a controlled benchmark. New features need runtime validation; no claim of matching Complementary yet.

## 0.2.1-alpha
Fix Iris 1.12.3 pack-load failure: colortex2ClearColor must use four explicit scalar components. GLSL scalar splat syntax is valid but the Iris directive parser rejects it. CI checks this syntax. Runtime confirmation pending.

## 0.2.2-alpha
Fix NVIDIA GLSL compiler C1503 errors on RGBA8 and RGBA16F. All four format declarations are now in Iris-readable block comments, per https://shaders.properties/current/reference/constants/buffer_format/ . No precision or visual settings changes. Runtime compilation remains pending.
