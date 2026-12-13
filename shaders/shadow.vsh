#version 330 compatibility
#include "/lib/options.glsl"
#include "/lib/shadow_space.glsl"
out vec2 uv;
out float opacity;
void main() {
    gl_Position = ftransform();
    gl_Position.xyz = warpShadow(gl_Position.xyz / gl_Position.w) * gl_Position.w;
    uv = (gl_TextureMatrix[0]*gl_MultiTexCoord0).xy;
    opacity = gl_Color.a;
}
