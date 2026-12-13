#version 330 compatibility
#include "/lib/options.glsl"
in vec4 mc_Entity;
out vec2 uv;
out vec2 lm;
out vec4 tint;
out vec3 normalView;
out vec3 posView;
flat out int materialId;
void main() {
    gl_Position = ftransform();
    uv = (gl_TextureMatrix[0] * gl_MultiTexCoord0).xy;
    lm = (gl_TextureMatrix[1] * gl_MultiTexCoord1).xy;
    tint = gl_Color;
    posView = (gl_ModelViewMatrix * gl_Vertex).xyz;
    normalView = normalize(gl_NormalMatrix * gl_Normal);
    materialId = int(mc_Entity.x + 0.5);
}
