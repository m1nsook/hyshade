#version 330 compatibility
#include "/lib/options.glsl"
uniform sampler2D colortex0;
uniform sampler2D colortex2;
uniform sampler2D colortex5;
uniform mat4 gbufferProjection;
uniform sampler2D depthtex0;
uniform sampler2D depthtex2;
uniform mat4 gbufferProjectionInverse;
in vec2 uv;
layout(location=0) out vec4 color;
float depthDistance(float z) {
    vec4 p = gbufferProjectionInverse * vec4(0.0,0.0,z*2.0-1.0,1.0);
    return abs(p.z/p.w);
}
vec3 positionAt(vec2 st,float z){
    vec4 p=gbufferProjectionInverse*vec4(st*2.0-1.0,z*2.0-1.0,1.0);
    return p.xyz/p.w;
}
float contactAO(vec2 st,float z,vec3 n){
    vec3 p=positionAt(st,z);
    if(abs(p.z)>48.0) return 0.0;
    vec2 radius=0.5*vec2(gbufferProjection[0][0],gbufferProjection[1][1])*AO_RADIUS/max(abs(p.z),0.5);
    float ao=0.0;
    for(int i=0;i<AO_SAMPLES;i++){
        float a=float(i)*2.39996323;
        float r=sqrt((float(i)+0.5)/float(AO_SAMPLES));
        vec2 q=st+vec2(cos(a),sin(a))*r*radius;
        if(any(lessThan(q,vec2(0.0)))||any(greaterThan(q,vec2(1.0)))) continue;
        float zz=texture(depthtex2,q).r;
        if(zz>=1.0) continue;
        vec3 delta=positionAt(q,zz)-p;
        float len=length(delta);
        float facing=max(dot(n,delta)/max(len,0.001)-0.07,0.0);
        ao+=facing*(1.0-smoothstep(0.04,AO_RADIUS,len))*smoothstep(0.025,0.07,len);
    }
    return clamp(ao*3.0/float(AO_SAMPLES),0.0,1.0)*(1.0-smoothstep(32.0,48.0,abs(p.z)));
}
void main() {
    vec3 c = texture(colortex0,uv).rgb;
#ifdef OUTLINES
    ivec2 size = textureSize(depthtex2,0);
    ivec2 p = clamp(ivec2(uv*vec2(size)),ivec2(0),size-1);
    float z = texelFetch(depthtex2,p,0).r;
    float visible = texelFetch(depthtex0,p,0).r;
    vec4 center = texelFetch(colortex2,p,0);
    if (center.a > 0.5 && z < 1.0 && abs(z-visible) < 0.000002) {
        float d = depthDistance(z);
        if (d < OUTLINE_DISTANCE) {
            vec3 n = normalize(center.xyz*2.0-1.0);
            float ridge=0.0, crease=0.0;
            const ivec2 offsets[4]=ivec2[4](ivec2(-1,0),ivec2(1,0),ivec2(0,-1),ivec2(0,1));
            for(int i=0;i<4;i++){
                ivec2 q=clamp(p+offsets[i]*OUTLINE_WIDTH,ivec2(0),size-1);
                vec4 adj=texelFetch(colortex2,q,0);
                if(adj.a<0.5) continue;
                float zz=texelFetch(depthtex2,q,0).r;
                if(zz>=1.0) continue;
                float delta=depthDistance(zz)-d;
                float angle=1.0-clamp(dot(n,normalize(adj.xyz*2.0-1.0)),-1.0,1.0);
                float closeEdge=1.0-smoothstep(0.10+d*0.005,0.45+d*0.012,abs(delta));
                float geometry=smoothstep(0.15,0.65,angle)*closeEdge;
                ridge=max(ridge,geometry*step(-0.005,delta));
                crease=max(crease,geometry*step(0.005,-delta));
            }
            float fade=1.0-smoothstep(OUTLINE_DISTANCE*0.55,OUTLINE_DISTANCE,d);
            c*=1.0-OUTLINE_DARK*crease*fade;
            c=mix(c,c+vec3(0.22,0.21,0.19)*(1.0-c),ridge*fade*min(OUTLINE_LIGHT*3.0,1.0));
        }
    }
#endif
    float lum=dot(c,vec3(0.2126,0.7152,0.0722));
    c=mix(vec3(lum),c,SATURATION);
    color=vec4(clamp(c,0.0,1.0),1.0);
}
