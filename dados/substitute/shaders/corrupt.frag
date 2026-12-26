#pragma header
uniform float amt;
uniform float tm;
float h(vec2 p){return fract(sin(dot(p,vec2(12.9898,78.233)))*43758.5453);}
void main(){
	vec2 uv=openfl_TextureCoordv;
	float a=clamp(amt,0.0,2.0);
	float b=floor(uv.y*28.0);
	if(h(vec2(b,floor(tm*14.0)))>=1.0-0.10*a) uv.x+=(h(vec2(b,floor(tm*22.0)+3.0))-0.5)*0.09*a;
	uv.x=clamp(uv.x,0.002,0.998);
	vec4 m=texture2D(bitmap,uv);
	if(a>0.02){
		float c=0.0035*a;
		m.r=texture2D(bitmap,vec2(min(uv.x+c,0.998),uv.y)).r;
		m.b=texture2D(bitmap,vec2(max(uv.x-c,0.002),uv.y)).b;
		m.rgb*=1.0-0.10*min(a,1.0)*step(0.5,fract(uv.y*180.0));
	}
	gl_FragColor=m;
}
