#version 330 compatibility
#include "/lib/options.glsl"
#include "/lib/atmosphere.glsl"
uniform mat4 gbufferModelViewInverse;
uniform vec3 sunPosition;
uniform float frameTimeCounter;
uniform vec3 cameraPosition;
in vec3 normalView;
flat in int materialId;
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
    if(materialId==10020){
        vec3 n=normalize(mat3(gbufferModelViewInverse)*normalView);
        vec3 w=(gbufferModelViewInverse*vec4(posView,1.0)).xyz+cameraPosition;
        if(n.y>0.5) n=normalize(n+vec3(sin(w.x*2.7+w.z*1.2+frameTimeCounter*1.4)*0.035,0.0,cos(w.z*2.2-w.x*0.8+frameTimeCounter)*0.035));
        vec3 v=normalize(mat3(gbufferModelViewInverse)*posView);
        vec3 sun=normalize(mat3(gbufferModelViewInverse)*sunPosition);
        float day=smoothstep(-0.10,0.18,sun.y);
        float fresnel=0.04+0.96*pow(1.0-clamp(dot(-v,n),0.0,1.0),5.0);
        float sky=clamp((lm.y-0.03125)/0.9375,0.0,1.0);
        float weight=WATER_REFLECTION*fresnel*sky;
        c.rgb=mix(c.rgb,skyTintAt(reflect(v,n),sun,day),weight);
        c.a=mix(c.a,1.0,weight);
    }
    float d=fogShape==1?max(length(posView.xz),abs(posView.y)):length(posView);
    c.rgb=mix(c.rgb,fogColor,smoothstep(fogStart,max(fogStart+0.01,fogEnd),d));
    color=c;
}
