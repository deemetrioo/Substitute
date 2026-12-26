-- a janela do jogo se mexe na tela do computador enquanto os dois constroem o mapa
local ok,ativa,cheia,solta=false,false,false,false
local lx,ly,lw,lh=0,0,0,0
local function suave(u) u=math.max(0,math.min(1,u)); return u*u*(3-2*u) end
local D,BX,BY,BW,BH
function liga()
  runHaxeFunction('janLiga',{}); local i=runHaxeFunction('janInfo',{}); if type(i)~='table' then ok=false; return end
  D={x=i[1],y=i[2],w=i[3],h=i[4]}; BX,BY,BW,BH=i[5],i[6],i[7],i[8]; if cheia then BX,BY,BW,BH=D.x,D.y,D.w,D.h; runHaxeFunction('janPos',{BX,BY,BW,BH}) end
  ativa=true; lw=0
end
local function modo(v) if v~=solta then solta=v; runHaxeFunction('janModo',{v}) end end
local function volta(fim) if not ativa then return end
  if cheia and not fim then if lw~=BW or lx~=BX or ly~=BY then lx,ly,lw,lh=BX,BY,BW,BH; modo(false); runHaxeFunction('janPos',{BX,BY,BW,BH}) end; return end
  ativa=false; solta=false; runHaxeFunction('janVolta',{}) end
function onCreatePost()
  local so=buildTarget; if so~='windows' and so~='linux' and so~='mac' then return end
  if difficultyName~='Hard' then return end
  runHaxeCode([[
    import openfl.Lib; import flixel.FlxG; import flixel.system.scaleModes.RatioScaleMode; import flixel.system.scaleModes.BaseScaleMode;
    var J={x:0,y:0,w:0,h:0,f:FlxG.fullscreen,m:false,on:false}; setVar('jan',J);
    function janCheia(){ return J.f; }
    function janLiga(){ var w=Lib.application.window; if(J.on) return null; J.f=FlxG.fullscreen; J.m=w.maximized; J.on=true;
      if(J.f){ FlxG.fullscreen=false; w.borderless=true; } if(J.m) w.maximized=false; J.x=w.x; J.y=w.y; J.w=w.width; J.h=w.height; return null; }
    function janModo(v){ if(v) FlxG.scaleMode=new BaseScaleMode(); else FlxG.scaleMode=new RatioScaleMode(); return null; }
    function janPos(x,y,l,a){ if(!J.on) return null; var w=Lib.application.window; if(w.width!=l||w.height!=a) w.resize(l,a); w.move(x,y); return null; }
    function janVolta(){ if(!J.on) return null; J.on=false; var w=Lib.application.window; FlxG.scaleMode=new RatioScaleMode();
      if(J.f){ w.borderless=false; w.resize(1280,720); w.move(J.x>0?J.x:60,J.y>0?J.y:60); FlxG.fullscreen=true; } else { w.resize(J.w,J.h); w.move(J.x,J.y); if(J.m) w.maximized=true; } return null; }
    function janInfo(){ var w=Lib.application.window; var d=w.display; var b=d==null?null:d.bounds; if(b==null) return [0.0,0.0,1280.0,720.0,w.x,w.y,w.width,w.height]; return [b.x,b.y,b.width,b.height,w.x,w.y,w.width,w.height]; }
    return null;
  ]])
  ok=true; cheia=runHaxeFunction('janCheia',{})==true; if cheia then liga() end -- em tela cheia ja sai no comeco e fica do tamanho da tela
end
-- um pulao de dois tempos e dois pulinhos de um tempo; o amassado e continuo dos dois lados da batida
local CHAO=.955
local function quica(bt,alt)
  local q=bt%4; local u,H,dur; if q<2 then u=q/2; H=alt; dur=2 else u=(q-2)%1; H=alt*.40; dur=1 end
  local d=math.min(u,1-u)*dur; local am=math.exp(-(d/.19)^2); local st=math.abs(1-2*u)*(1-am)*(dur/2)
  return 4*u*(1-u)*H,1+.085*am-.055*st,1-.105*am+.075*st
end
local function anda(b,L) local n=math.floor(b); local u=suave(((b-n)*4)/2); local a,c=L(n),L(n+1); return a+(c-a)*u end
local function lado(ini,fim) return function(n) if n<=ini or n>=fim then return .5 end; return (n-ini)%2==1 and .285 or .715 end end
local L1,L2=lado(8,20),lado(24,33)
local function parte(b)
  local bt=b*4
  if b>=7.75 and b<20.4 then local y,mw,mh=quica(bt,.36); if b<8 then y=0 end; return suave((b-7.75)/.25)*(1-suave((b-20)/.4)),anda(b,L1),nil,.54*mw,.54*mh,y end
  if b>=23.75 and b<34.4 then local k=suave((b-23.75)/.25)*(1-suave((b-34)/.4)); if b<24 then return k,.5,nil,.52*1.085,.52*.895,0 end
    if b<33 then local y,mw,mh=quica(bt,.385); return k,anda(b,L2),nil,.52*mw,.52*mh,y end
    local u=math.min(1,b-33); local am=math.exp(-(math.min(u,1-u)*4/.19)^2); local y=4*u*(1-u)*.80; return k,.5,nil,.52*(1+.085*am),.52*(1-.105*am),y end
  if b>=56 and b<62 then local k=suave((b-56)/.25); local n=math.floor((b-56)*2); local u=((b-56)*2)%1; local s=1-math.exp(-u*7)*math.cos(u*20); local P={{.62,.86},{.95,.45},{.42,.95},{.90,.60},{.55,.40},{.36,.98},{1.0,.38},{.50,.95},{.80,.42},{.34,.96},{.98,.34},{.30,.30}}
    local p,q=P[math.max(1,n)],P[math.min(12,n+1)]; local tr=.006*math.min(1,(b-56)/2); return k,.5+(math.random()-.5)*tr*2,.5+(math.random()-.5)*tr*2,p[1]+(q[1]-p[1])*s,p[2]+(q[2]-p[2])*s end
end
function onUpdatePost()
  if not ok or inGameOver then return end
  local b=getSongPosition()/(stepCrochet*16); local k,cx,cy,w,h,ch=parte(b)
  if not k then volta(b>62); return end
  if not ativa then liga(); if not ok then return end end; modo(true)
  local L,A=math.min(D.w,D.h*16/9),math.min(D.h,D.w*9/16); if D.w/D.h>16/9 then L=A*16/9 end
  local ww,hh=math.min(D.w,L*w),math.min(D.h*.98,A*h); local x,y=D.x+cx*D.w-ww/2,ch and D.y+(CHAO-ch)*D.h-hh or D.y+cy*D.h-hh/2
  ww=BW+(ww-BW)*k; hh=BH+(hh-BH)*k; x=BX+(x-BX)*k; y=BY+(y-BY)*k
  x=math.max(D.x,math.min(D.x+D.w-ww,x)); ww=math.floor(ww/2+.5)*2; hh=math.floor(hh/2+.5)*2; x=math.floor(x+.5); y=math.floor(y+.5)
  if x~=lx or y~=ly or ww~=lw or hh~=lh then lx,ly,lw,lh=x,y,ww,hh; runHaxeFunction('janPos',{x,y,ww,hh}) end
end
function onGameOver() volta(true) end
function onEndSong() volta(true) end
function onDestroy() volta(true) end
