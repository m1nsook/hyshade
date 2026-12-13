# Alpha validation

Target setup: Minecraft 26.3, Fabric, compatible Iris/Sodium, RTX 3050 Laptop 4 GB, 1920x1080, 12 chunks, fancy clouds, Quality preset.

1. Launch without shaders and record baseline FPS, 1% lows, GPU usage and VRAM.
2. Enable HyShade; check latest.log for shader compile/link errors. Test singleplayer and Hypixel Garden, interiors, crops, entities, holograms, HUD, held items, clouds, rain, water and glass.
3. Compare same camera position and time for each profile; warm up chunks before recording 60 seconds of frame times.
4. Goal: sustained 70 FPS (14.29 ms/frame), with no recurring shader errors or severe visual artifacts.
5. Check outline stability at distance and around held items, shadow acne, foliage cutouts, material highlights, night lighting and cave visibility.

No measured results yet. This is a prototype, not a release-quality claim. Normal-aware terrain outlines may still bleed through overlapping entity geometry; labPBR and water reflections are not implemented. Rain visuals are hidden only with supported Iris weather directive.

0.1.1: compare barn entrance, torch-lit interior and open field with reset Quality settings; check foliage mask, corner highlights and shadow contrast.

0.2.0: compare same view with Complementary at daytime and night, check sky gradients, sun/moon/stars, contact AO halos, shadow filtering, bloom, water vs glass, and 60-second frame-time capture. Sky reflections are not scene reflections. Test with Quality first.

0.2.1: regression check for Iris directive parsing (colortex2ClearColor requires four explicit arguments); confirm the Quality profile and settings appear, then check runtime compilation. Previous v0.2.0 failed during pack loading before GPU compilation.

0.2.2: Verify terrain cutout and both bloom programs compile without undefined image format identifiers. Check HDR scene and bloom buffers preserve floating-point range. CI rejects bare format identifiers in executable shader code.
