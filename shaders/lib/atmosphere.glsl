#ifndef HYSHADE_ATMOSPHERE
#define HYSHADE_ATMOSPHERE
vec3 skyTintAt(vec3 ray,vec3 sun,float day){
    vec3 horizon=mix(vec3(0.10,0.15,0.23),vec3(0.67,0.80,0.94),day);
    vec3 zenith=mix(vec3(0.025,0.045,0.085),vec3(0.23,0.49,0.85),day);
    vec3 c=mix(horizon,zenith,pow(max(ray.y,0.0),0.45));
    return c+vec3(0.30,0.21,0.12)*pow(max(dot(ray,sun),0.0),12.0)*day*SKY_HAZE;
}
#endif
