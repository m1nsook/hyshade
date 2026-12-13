#version 330 compatibility
uniform sampler2D colortex0;
in vec2 uv;
/* RENDERTARGETS: 4 */
/*
const int colortex4Format = RGBA16F;
*/
layout(location=0) out vec4 bloom;
void main(){
    vec2 px=1.5/vec2(textureSize(colortex0,0));
    vec3 c=vec3(0.0);
    for(int y=-1;y<=1;y++) for(int x=-1;x<=1;x++){
        vec3 t=texture(colortex0,clamp(uv+vec2(x,y)*px,vec2(0.0),vec2(1.0))).rgb;
        float l=max(t.r,max(t.g,t.b));
        c+=t*max(l-0.85,0.0)/max(l,0.001);
    }
    bloom=vec4(c/9.0,1.0);
}
