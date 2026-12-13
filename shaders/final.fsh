#version 330 compatibility
#include "/lib/options.glsl"
uniform sampler2D colortex0;
uniform sampler2D depthtex0;
uniform sampler2D depthtex2;
uniform mat4 gbufferProjectionInverse;
in vec2 uv;
layout(location=0) out vec4 color;
float distanceAt(vec2 st,float z) {
    vec4 p = gbufferProjectionInverse * vec4(st*2.0-1.0,z*2.0-1.0,1.0);
    return abs(p.z/p.w);
}
void main() {
    vec3 c = texture(colortex0,uv).rgb;
#ifdef OUTLINES
    float z = texture(depthtex2,uv).r;
    float visible = texture(depthtex0,uv).r;
    if (z < 1.0 && abs(z-visible) < 0.000002) {
        float d = distanceAt(uv,z);
        if (d < OUTLINE_DISTANCE) {
            vec2 px = float(OUTLINE_WIDTH)/vec2(textureSize(depthtex2,0));
            vec2 x = vec2(px.x,0.0), y = vec2(0.0,px.y);
            // Perspective depth is affine on planar surfaces; second difference rejects slopes.
            float a = texture(depthtex2,uv-x).r;
            float b = texture(depthtex2,uv+x).r;
            float e = texture(depthtex2,uv-y).r;
            float f = texture(depthtex2,uv+y).r;
            float gx = (a+b-2.0*z)*d*d;
            float gy = (e+f-2.0*z)*d*d;
            float ridge = smoothstep(0.006,0.035,max(gx,gy));
            float crease = smoothstep(0.006,0.035,max(-gx,-gy));
            float fade = 1.0-smoothstep(OUTLINE_DISTANCE*0.6,OUTLINE_DISTANCE,d);
            c = mix(c,c*(1.0-OUTLINE_DARK),crease*fade);
            c = mix(c,c+(1.0-c)*OUTLINE_LIGHT,ridge*fade);
        }
    }
#endif
    float lum = dot(c,vec3(0.2126,0.7152,0.0722));
    c = mix(vec3(lum),c,SATURATION);
    color = vec4(clamp(c,0.0,1.0),1.0);
}
