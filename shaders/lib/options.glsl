#ifndef HYSHADE_OPTIONS
#define HYSHADE_OPTIONS
#define OUTLINES
#define LIGHTING_BLEND 0.85 // [0.00 0.40 0.65 0.85 1.00]
#define OUTLINE_WIDTH 1 // [1 2 3]
#define OUTLINE_LIGHT 0.20 // [0.00 0.08 0.12 0.16 0.20 0.25 0.35]
#define OUTLINE_DARK 0.12 // [0.00 0.06 0.12 0.18 0.24 0.35]
#define OUTLINE_DISTANCE 48.0 // [16.0 32.0 48.0 64.0 96.0]
#define SHADOW_STRENGTH 0.85 // [0.00 0.25 0.45 0.65 0.85 1.00]
#define TORCH_WARMTH 0.24 // [0.00 0.06 0.12 0.18 0.24]
#define SATURATION 1.04 // [0.90 1.00 1.04 1.08 1.12 1.20]
#define MATERIAL_SPECULAR 0.30 // [0.00 0.10 0.20 0.30 0.45 0.60]
const int shadowMapResolution = 2048; // [512 1024 2048 3072 4096]
const float shadowDistance = 96.0; // [32.0 48.0 64.0 80.0 96.0 128.0]
const float shadowDistanceRenderMul = 1.0;
#define AO_STRENGTH 0.45 // [0.00 0.20 0.35 0.45 0.60 0.80]
#define AO_RADIUS 0.65 // [0.25 0.40 0.65 0.90 1.20]
#define AO_SAMPLES 8 // [4 8 12]
#define BLOOM_STRENGTH 0.14 // [0.00 0.07 0.14 0.22 0.35]
#define SKY_HAZE 0.45 // [0.00 0.20 0.45 0.65 0.85]
#define SHADOW_SOFTNESS 1.5 // [0.5 1.0 1.5 2.0 3.0]
#define WATER_REFLECTION 0.35 // [0.00 0.15 0.35 0.55 0.75]
#define SUNLIGHT 1.00 // [0.60 0.80 1.00 1.20 1.40]
#endif
