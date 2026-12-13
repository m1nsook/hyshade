#version 330 compatibility
out vec4 skyVertexColor;
out vec3 skyView;
void main(){
    gl_Position=ftransform();
    skyVertexColor=gl_Color;
    skyView=(gl_ModelViewMatrix*gl_Vertex).xyz;
}
