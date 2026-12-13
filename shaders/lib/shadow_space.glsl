#ifndef HYSHADE_SHADOW_SPACE
#define HYSHADE_SHADOW_SPACE
vec3 warpShadow(vec3 p) {
    p.xy /= 0.72 + 0.28 * length(p.xy);
    return p;
}
#endif
