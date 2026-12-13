#version 330 compatibility
uniform sampler2D gtexture;
in vec2 uv;
in float opacity;
/* RENDERTARGETS: 0 */
layout(location=0) out vec4 color;
void main() {
    vec4 t = texture(gtexture,uv);
    if (t.a*opacity < 0.1) discard;
    color = vec4(t.rgb,1.0);
}
