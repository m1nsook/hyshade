#version 330 compatibility
uniform sampler2D gtexture;
uniform sampler2D lightmap;
uniform float alphaTestRef;
uniform float fogStart;
uniform float fogEnd;
uniform vec3 fogColor;
uniform int fogShape;
in vec2 uv;
in vec2 lm;
in vec4 tint;
in vec3 posView;
/* RENDERTARGETS: 0 */
layout(location=0) out vec4 color;
void main(){
    vec4 c=texture(gtexture,uv)*tint;
    if(c.a < max(alphaTestRef,0.001)) discard;
    c.rgb*=texture(lightmap,lm).rgb;
    float d=fogShape==1?max(length(posView.xz),abs(posView.y)):length(posView);
    c.rgb=mix(c.rgb,fogColor,smoothstep(fogStart,max(fogStart+0.01,fogEnd),d));
    color=c;
}
