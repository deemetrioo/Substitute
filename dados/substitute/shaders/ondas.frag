#pragma header
// Am I Him?: um rosto feito com a onda da voz. abre=0 e uma linha so
uniform float tm;
uniform float abre;
uniform float amp;
uniform float vol;
uniform float queb;
uniform float ca;
uniform float cb;
uniform float mx;
uniform float brilho;
uniform float dx;
uniform float mis;
uniform float fundo;
uniform float modo;
uniform vec3 cor;
float h(float n){return fract(sin(n*91.345)*47453.5453);}
float cel(float id,vec2 u){
	float c=mod(id,5.0);
	float l=floor(id/5.0);
	u=clamp(u+vec2(dx,0.0),vec2(0.004),vec2(0.996));
	return texture2D(bitmap,vec2((c+u.x)/5.0,(l+u.y)/6.0)).r;
}
float voz(float x){return vol*(sin(x*0.021+tm*23.0)+0.6*sin(x*0.047-tm*31.0)+0.45*sin(x*0.103+tm*41.0));}
void main(){
	vec2 uv=openfl_TextureCoordv;
	vec2 p=uv*vec2(1280.0,720.0);
	float ab=max(abre,0.0005);
	float gx=1.0-0.93*abre;
	float esp=8.0*ab;
	float w=voz(p.x)*46.0*gx;
	float dc=(p.y-360.0-w)/esp;
	float r0=floor(dc);
	float s=0.0;
	for(int i=-1;i<2;i++){
		float r=clamp(r0+float(i),-45.0,44.0);
		float v=(r+45.5)/90.0;
		float n=h(r+floor(tm*13.0)*7.0)-0.5;
		vec2 u=vec2(uv.x+n*queb*0.34,v);
		float mm=mix(mx,step(0.5+0.03*sin(v*70.0+tm*6.0)-dx,uv.x),mis);
		float l=mix(cel(ca,u),cel(cb,u),mm)*(1.0-0.55*queb*step(0.0,h(r*3.1+floor(tm*9.0))-0.45));
		float a=amp*l*5.4;
		float f=p.x*0.72+tm*9.0+r*1.7;
		float y=360.0+w+(r+0.5)*esp+a*sin(f)+n*queb*10.0;
		float d=abs(p.y-y)/sqrt(1.0+a*a*0.52*cos(f)*cos(f));
		float b=mix(1.0,0.13+1.0*smoothstep(0.06,0.62,l),smoothstep(0.02,0.25,abre));
		s=max(s,b*(1.0-smoothstep(0.35,1.35,d)));
		s=max(s,b*0.16*exp(-d*0.30));
	}
	if(modo>0.5){
		// 1 = linhas em pe   2 = uma espiral so
		s=0.0;
		vec2 c=vec2(640.0,372.0);
		vec2 q=p-c;
		float ra=max(length(q),0.5);
		float an=atan(q.y,q.x)/6.2831853;
		float ac=modo<1.5?p.x:ra+an*8.0;
		float al=modo<1.5?p.y:an*6.2831853*ra;
		ac+=vol*(5.0*sin(al*0.031+tm*21.0)+3.0*sin(al*0.012-tm*13.0));
		r0=floor(ac/8.0);
		for(int i=-1;i<2;i++){
			float r=r0+float(i);
			float rc=(r+0.5)*8.0;
			float n=h(r+floor(tm*13.0)*7.0)-0.5;
			vec2 sp=modo<1.5?vec2(rc,p.y+n*queb*150.0):c+q/ra*(rc-an*8.0)+vec2(n*queb*120.0,0.0);
			vec2 u=sp/vec2(1280.0,720.0);
			float mm=mix(mx,step(0.5+0.03*sin(u.y*70.0+tm*6.0),uv.x),mis);
			float l=mix(cel(ca,u),cel(cb,u),mm)*(1.0-0.5*queb*step(0.0,h(r*3.1+floor(tm*9.0))-0.45))*abre;
			float a=amp*l*5.4;
			float f=al*0.72+tm*9.0+r*1.7;
			float d=abs(ac-rc-a*sin(f))/sqrt(1.0+a*a*0.52*cos(f)*cos(f));
			float b=0.11+1.0*smoothstep(0.06,0.62,l);
			s=max(s,b*(1.0-smoothstep(0.35,1.35,d)));
			s=max(s,b*0.16*exp(-d*0.30));
		}
	}
	s*=brilho;
	float al=max(fundo,clamp(s*1.15,0.0,1.0));
	gl_FragColor=vec4(cor*s,al);
}
