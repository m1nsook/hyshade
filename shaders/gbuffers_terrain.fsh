#version 330 compatibility
#include "/lib/options.glsl"
#include "/lib/shadow_space.glsl"
uniform sampler2D gtexture;
uniform sampler2D lightmap;
uniform sampler2D shadowtex0;
uniform mat4 gbufferModelViewInverse;
uniform mat4 shadowModelView;
uniform mat4 shadowProjection;
uniform vec3 shadowLightPosition;
uniform vec3 sunPosition;
uniform vec3 fogColor;
uniform float fogStart;
uniform float fogEnd;
uniform int fogShape;
uniform int isEyeInWater;
uniform float alphaTestRef;
in vec2 uv;
in vec2 lm;
in vec4 tint;
in vec3 normalView;
in vec3 posView;
flat in int materialId;
/* RENDERTARGETS: 0 */
layout(location=0) out vec4 color;
float shadowAt(vec3 p, vec3 n, float ndl) {
    vec3 world = (gbufferModelViewInverse * vec4(p + n * 0.035, 1.0)).xyz;
    vec4 clip = shadowProjection * shadowModelView * vec4(world, 1.0);
    vec3 q = warpShadow(clip.xyz / clip.w) * 0.5 + 0.5;
    float texel = 1.0 / float(shadowMapResolution);
    if (any(lessThan(q, vec3(2.0 * texel))) || any(greaterThan(q, vec3(1.0 - 2.0 * texel)))) return 1.0;
    float z = q.z - mix(0.0014, 0.0004, ndl);
    float s = 0.0;
    s += step(z, texture(shadowtex0, q.xy + vec2(-0.65,-0.65)*texel).r);
    s += step(z, texture(shadowtex0, q.xy + vec2( 0.65,-0.65)*texel).r);
    s += step(z, texture(shadowtex0, q.xy + vec2(-0.65, 0.65)*texel).r);
    s += step(z, texture(shadowtex0, q.xy + vec2( 0.65, 0.65)*texel).r);
    return mix(s * 0.25, 1.0, smoothstep(shadowDistance*0.75, shadowDistance, length(p.xz)));
}
void main() {
    vec4 base = texture(gtexture, uv) * tint;
    if (base.a < max(alphaTestRef, 0.01)) discard;
    vec3 n = normalize(normalView);
    vec3 l = normalize(shadowLightPosition);
    float ndl = max(dot(n,l),0.0);
    float sky = clamp((lm.y-0.03125)/0.9375,0.0,1.0);
    float block = clamp((lm.x-0.03125)/0.9375,0.0,1.0);
    float sunHeight = (mat3(gbufferModelViewInverse)*normalize(sunPosition)).y;
    float day = smoothstep(-0.05,0.16,sunHeight);
    float direct = smoothstep(0.35,0.95,sky) * day;
    vec3 lit = base.rgb * texture(lightmap,lm).rgb;
    float shade = 1.0;
    if (direct > 0.01 && ndl > 0.01 && length(posView.xz) < shadowDistance) shade = shadowAt(posView,n,ndl);
    lit *= 1.0 - SHADOW_STRENGTH * direct * ndl * (1.0-shade);
    lit *= mix(vec3(1.0),vec3(1.0+TORCH_WARMTH,1.0,1.0-TORCH_WARMTH),block*(1.0-sky*0.5));
    if (materialId >= 10001 && materialId <= 10003 && direct > 0.01 && ndl > 0.01) {
        float exponent = materialId == 10003 ? 48.0 : 24.0;
        vec3 halfway = normalize(l-normalize(posView));
        float highlight = pow(max(dot(n,halfway),0.0),exponent)*ndl*direct*shade*MATERIAL_SPECULAR;
        lit += mix(vec3(1.0),base.rgb,0.55)*highlight;
    }
    float d = fogShape == 1 ? max(length(posView.xz),abs(posView.y)) : length(posView);
    float fog = smoothstep(fogStart,max(fogStart+0.01,fogEnd),d);
    color = vec4(mix(lit,fogColor,fog),base.a);
}
