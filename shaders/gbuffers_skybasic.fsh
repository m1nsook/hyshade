#version 330 compatibility
#include "/lib/options.glsl"
#include "/lib/atmosphere.glsl"
uniform int renderStage;
uniform mat4 gbufferModelViewInverse;
uniform vec3 sunPosition;
uniform vec3 skyColor;
in vec4 skyVertexColor;
in vec3 skyView;
/* RENDERTARGETS: 0 */
layout(location=0) out vec4 color;
void main(){
    color=skyVertexColor;
#ifdef MC_RENDER_STAGE_SKY
    if(renderStage==MC_RENDER_STAGE_SKY){
        vec3 ray=normalize(mat3(gbufferModelViewInverse)*skyView);
        vec3 sun=normalize(mat3(gbufferModelViewInverse)*sunPosition);
        float day=smoothstep(-0.10,0.18,sun.y);
        color=vec4(mix(skyColor,skyTintAt(ray,sun,day),0.80),skyVertexColor.a);
    }
#endif
}
