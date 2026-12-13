#version 330 compatibility
uniform sampler2D colortex4;
in vec2 uv;
/* RENDERTARGETS: 5 */
/*
const int colortex5Format = RGBA16F;
*/
layout(location=0) out vec4 bloom;
void main(){
    vec2 px=2.0/vec2(textureSize(colortex4,0));
    vec3 c=vec3(0.0);
    float total=0.0;
    for(int y=-2;y<=2;y++) for(int x=-2;x<=2;x++){
        float w=exp(-0.5*float(x*x+y*y));
        c+=texture(colortex4,clamp(uv+vec2(x,y)*px,vec2(0.0),vec2(1.0))).rgb*w;
        total+=w;
    }
    bloom=vec4(c/total,1.0);
}
