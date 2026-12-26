#pragma header
// cena: dentro da agua as cores se invertem e a imagem balanca
uniform sampler2D agua;
uniform float tm;
uniform vec4 g1;
uniform vec4 g2;
uniform vec4 g3;
uniform vec4 g4;
uniform vec4 g5;
uniform vec4 g6;
uniform vec4 g7;
uniform vec4 g8;
uniform vec4 g9;
uniform vec4 g10;

// superficie vinda da simulacao (96 colunas, altura em 16 bits: 0 a 2 telas)
float col(float i){
	vec4 t=texture2D(agua,vec2((clamp(i,0.0,95.0)+0.5)/96.0,0.5));
	return (floor(t.r*255.0+0.5)*256.0+floor(t.g*255.0+0.5))/65535.0*1440.0-360.0;
}
float sup(float x){
	float c=x/1280.0*95.0;
	float i=floor(c);
	float f=c-i;
	float a=col(i-1.0);
	float b=col(i);
	float d=col(i+1.0);
	float e=col(i+2.0);
	return b+0.5*f*(d-a+f*(2.0*a-5.0*b+4.0*d-e+f*(3.0*(b-d)+e-a)));
}
// x = dentro, y = faixa de espuma perto da superficie
vec2 mar(vec2 p){
	float h=sup(p.x);
	float k=(sup(p.x+14.0)-sup(p.x-14.0))/28.0;
	h=sup(clamp(p.x-clamp(k,-1.2,1.2)*16.0,0.0,1280.0)); // crista inclina pra frente
	float d=(h-p.y)/sqrt(1.0+k*k);
	float g=0.0;
	g=max(g,1.0-smoothstep(g1.z-1.0,g1.z+0.5,length((p-g1.xy)*vec2(1.0,g1.w))));
	g=max(g,1.0-smoothstep(g2.z-1.0,g2.z+0.5,length((p-g2.xy)*vec2(1.0,g2.w))));
	g=max(g,1.0-smoothstep(g3.z-1.0,g3.z+0.5,length((p-g3.xy)*vec2(1.0,g3.w))));
	g=max(g,1.0-smoothstep(g4.z-1.0,g4.z+0.5,length((p-g4.xy)*vec2(1.0,g4.w))));
	g=max(g,1.0-smoothstep(g5.z-1.0,g5.z+0.5,length((p-g5.xy)*vec2(1.0,g5.w))));
	g=max(g,1.0-smoothstep(g6.z-1.0,g6.z+0.5,length((p-g6.xy)*vec2(1.0,g6.w))));
	g=max(g,1.0-smoothstep(g7.z-1.0,g7.z+0.5,length((p-g7.xy)*vec2(1.0,g7.w))));
	g=max(g,1.0-smoothstep(g8.z-1.0,g8.z+0.5,length((p-g8.xy)*vec2(1.0,g8.w))));
	g=max(g,1.0-smoothstep(g9.z-1.0,g9.z+0.5,length((p-g9.xy)*vec2(1.0,g9.w))));
	g=max(g,1.0-smoothstep(g10.z-1.0,g10.z+0.5,length((p-g10.xy)*vec2(1.0,g10.w))));
	float ar=clamp(d,0.0,1.0);
	float es=(1.0-smoothstep(3.0,5.0+min(9.0,abs(k)*16.0),d))*ar;
	return vec2(max(ar,g),es);
}
vec3 vira(vec3 c){
	float l=dot(c,vec3(0.3,0.5,0.2));
	if(c.r-c.b>0.12) return l<0.46?mix(vec3(0.055,0.075,0.25),vec3(0.12,0.17,0.50),smoothstep(0.27,0.46,l)):mix(vec3(0.12,0.17,0.50),vec3(0.24,0.34,0.80),smoothstep(0.48,0.72,l));
	if(l<0.10) return mix(vec3(0.985,0.975,0.93),vec3(1.0,0.90,0.52),smoothstep(0.075,0.10,l));
	if(l<0.58) return mix(vec3(1.0,0.76,0.08),vec3(1.0,0.90,0.50),smoothstep(0.13,0.50,l));
	return mix(vec3(0.20,0.27,0.62),vec3(0.039,0.051,0.173),smoothstep(0.60,0.92,l));
}
void main(){
	vec2 uv=openfl_TextureCoordv;
	vec2 p=vec2(uv.x*1280.0,(1.0-uv.y)*720.0);
	vec2 o=mar(p);
	vec4 m=texture2D(bitmap,uv);
	vec3 c=m.rgb;
	if(o.x>0.001){
		vec2 r=vec2(sin(p.y*0.030+tm*2.6)*3.2+sin(p.y*0.071-tm*3.7)*1.6,sin(p.x*0.021+tm*2.1)*2.4);
		vec3 w=vira(texture2D(bitmap,clamp(uv+r/vec2(1280.0,720.0),0.001,0.999)).rgb);
		w=mix(w,vec3(0.985,0.975,0.93),o.y);
		c=mix(c,w,o.x);
	}
	gl_FragColor=vec4(c,m.a);
}
