luaDebugMode=false
-- NAO CHORAS: o coracao do meme contra o Boyfriend original. no meio o jogo "cai" e era tudo dentro do Studio dele.
local L='en'
local T={
en={['sc']="Score",['mi']="Misses",['ac']="Accuracy",['t1']="i am a tree",['t2']="this is my favorite song",['t3']="trees cant dance. watch this",['t4']="beep",['t5']="AAAAAAAAA",['t6']="who deleted the floor",['t7']="he has so much aura"},
pt={['sc']="Pontos",['mi']="Erros",['ac']="Precisão",['t1']="eu sou uma árvore",['t2']="essa é minha música favorita",['t3']="árvore não dança. olha isso",['t4']="beep",['t5']="AAAAAAAAA",['t6']="quem apagou o chão",['t7']="quanta aura mano"},
es={['sc']="Puntos",['mi']="Fallos",['ac']="Precisión",['t1']="soy un árbol",['t2']="es mi canción favorita",['t3']="los árboles no bailan. mira",['t4']="beep",['t5']="AAAAAAAAA",['t6']="quién borró el piso",['t7']="cuánta aura tiene"},
fr={['sc']="Score",['mi']="Ratés",['ac']="Précision",['t1']="je suis un arbre",['t2']="c'est ma chanson préférée",['t3']="un arbre ça danse pas. regarde",['t4']="beep",['t5']="AAAAAAAAA",['t6']="qui a supprimé le sol",['t7']="il a trop d'aura"},
de={['sc']="Punkte",['mi']="Fehler",['ac']="Genauigkeit",['t1']="ich bin ein baum",['t2']="das ist mein lieblingslied",['t3']="bäume tanzen nicht. schau",['t4']="beep",['t5']="AAAAAAAAA",['t6']="wer hat den boden gelöscht",['t7']="der hat so viel aura"},
it={['sc']="Punti",['mi']="Errori",['ac']="Precisione",['t1']="sono un albero",['t2']="è la mia canzone preferita",['t3']="gli alberi non ballano. guarda",['t4']="beep",['t5']="AAAAAAAAA",['t6']="chi ha cancellato il pavimento",['t7']="quanta aura che ha"},
ru={['sc']="Очки",['mi']="Промахи",['ac']="Точность",['t1']="я дерево",['t2']="это моя любимая песня",['t3']="деревья не танцуют. смотри",['t4']="beep",['t5']="ААААААААА",['t6']="кто удалил пол",['t7']="сколько у него ауры"}}
local function t(k) return (T[L] or T.en)[k] or T.en[k] end
local bar,ei=0,1
local fase='p'           -- p praca, d desconectado, l carregando, s studio, q queda, x fim
local ultO,ultB,ultD,longO=-9999,-9999,0,0
local FX,FY=250,762      -- pes do coracao na praca
local BX,BY=770,100
local bx0,by0=0,0
local pz,px,py,pa,hz=0,0,0,0,0
local cm={0,0,0,0,0}
local ax,axx=640,640
local zo,zoA=.8,.8
local shA,shT,shD=0,0,1
local vel,velA=0,0       -- velocidade das nuvens subindo
local q0=0
local LOG={}
local fah=0
local falado=false
local ss,tq=nil,0
local camOn=true
local seis,sx0,sy0,tq0=nil,nil,nil,0
local SG={[0]='L','D','U','R'}
local DX,DY={[0]=-1,0,0,1},{[0]=0,1,-1,0}
local ARV={{-60,570,.62,'da',0},{205,556,.55,'db',5},{640,548,.52,'dc',0},{1060,556,.55,'db',10},{1330,570,.62,'da',10}}
local NUV={}
local LAS={}
local function vis(g,b) setProperty(g..'.visible',b) end
local function img(tag,f,x,y,k,front,sf) makeLuaSprite(tag,'subst/'..f,x,y); if k and k~=1 then scaleObject(tag,k,k) end; setProperty(tag..'.antialiasing',true); if sf then setScrollFactor(tag,sf,sf) end; addLuaSprite(tag,front or false) end
local function tex(tag,s,x,y,sz,w,al,cor,cam,fo) makeLuaText(tag,s,w or 0,x,y); setTextFont(tag,fo or 'roblox.ttf'); setTextSize(tag,sz); setTextAlignment(tag,al or 'center'); setTextColor(tag,cor or 'FFFFFF'); setTextBorder(tag,2,'000000'); setObjectCamera(tag,cam or 'hud'); setProperty(tag..'.antialiasing',true); addLuaText(tag,true) end
local PG={nc_cho="'subst/nc_cho','subst/nc_cho2','subst/nc_cho3'",nc_cho_v="'subst/nc_cho_v','subst/nc_cho_v2'"}
local function anim(tag,f,k,L_,front) makeAnimatedLuaSprite(tag,'subst/'..f,0,0); if PG[f] then runHaxeCode("var s=game.getLuaObject('"..tag.."'); var f=Paths.getMultiAtlas(["..PG[f].."]); s.frames=f; return null;") end; for _,a in ipairs(L_) do addAnimationByPrefix(tag,a[1],a[1]..'_',a[2],a[3] or false) end; playAnim(tag,L_[1][1],true); scaleObject(tag,k,k); updateHitbox(tag); setProperty(tag..'.antialiasing',true); addLuaSprite(tag,front or false) end
local function treme(a,d) if a>=shA*math.max(0,shT/shD) then shA=a; shT=d; shD=d end end
local function clarao(d,c) runHaxeCode("game.camGame.flash(0x"..(c or 'FFFFFFFF')..","..d..",null,true); return null;") end
-- chat do Roblox de hoje: nome colorido
local NC={Tree='4BD964',['TREE (real)']='4BD964',NaoChoras='FF5A6A',Boyfriend='6FD6FF'}
local function chatY() for i=1,4 do local g=LOG[#LOG-4+i]; setTextString('cn'..i,g and g.n..':' or ''); setTextString('ct'..i,g and g.s or ''); if g then setTextColor('cn'..i,NC[g.n] or 'FFFFFF'); setProperty('ct'..i..'.x',26+getProperty('cn'..i..'.width')) end end end
local function fala(k,n) LOG[#LOG+1]={s=t(k),n=n}; chatY() end
local function pes(tag,x,y,k,K,fy) setProperty(tag..'.x',x-450*K*k); setProperty(tag..'.y',y-fy*K*k) end
local ck,ca='idle',''
local function cho(a,f) if f or ca~=a then ca=a; playAnim('cho',a,true); if fase=='q' then playAnim('chv',a,true) end end end
local function noAr(b) vis('cho',not b); vis('chv',b) end
function FAH() fah=1; playAnim('chv','torre',true); noAr(true); ca='torre'; ultO=getSongPosition()+420; treme(.030,.5); pz=pz+.10; hz=.05; setProperty('fah.alpha',1); setProperty('fah.angle',-6) end
function onCreate()
  local op=getModSetting('language'); L=({['Português']='pt',['Español']='es',['Français']='fr',['Deutsch']='de',['Italiano']='it',['Русский']='ru'})[op] or 'en'
  setPropertyFromClass('openfl.Lib','application.window.title','SUBSTITUTE - Não Choras'); setPropertyFromClass('flixel.FlxG','mouse.visible',false)
  makeLuaSprite('ceu','subst/nc_ceu',-700,-300); scaleObject('ceu',2700/64,1.09); setScrollFactor('ceu',0,0); addLuaSprite('ceu',false)
  makeLuaSprite('ceu2',nil,-700,-400); makeGraphic('ceu2',2700,1550,'2A1258'); setScrollFactor('ceu2',0,0); setProperty('ceu2.alpha',0); addLuaSprite('ceu2',false)
  for i=1,2 do img('est'..i,'nc_estrelas',-60,-260+(i-1)*1240,1.25,false,0); setProperty('est'..i..'.alpha',0) end
  local N={{1,-420,40,1.,.35},{2,380,-70,.9,.3},{3,1010,80,1.1,.3},{2,1380,-20,1.15,.4},{3,60,190,.8,.25},{1,820,-190,.75,.25}}
  for i,n in ipairs(N) do img('nu'..i,'nc_nuvem'..n[1],n[2],n[3],n[4],false,n[5]); NUV[i]={x=n[2],y=n[3],k=n[4],v=.5+n[4]*.6} end
  img('brinq','nc_brinq',-460,-246,1,false,.92); img('chao','nc_chao',-460,-246,1,false)
  img('caixa','nc_caixa',-460,-246,1,false); vis('caixa',false)
  for i=1,5 do local k=({1,2,3,4,5})[i]; img('la'..i,'nc_lasca'..k,0,0,({1.0,.7,.6,.6,.8})[i]); vis('la'..i,false); LAS[i]={x=({-250,250,1120,560,1420})[i],y=900+i*260,v=({.9,1.5,1.25,.75,1.1})[i]} end
  for i,a in ipairs(ARV) do anim('ar'..i,'nc_arv',a[3]/.62,{{'da',25,true},{'db',25,true},{'dc',25,true},{'dq',25,true}}); playAnim('ar'..i,a[4],true,false,a[5]); setProperty('ar'..i..'.x',a[1]-360*.85*a[3]/.62); setProperty('ar'..i..'.y',a[2]-520*.85*a[3]/.62) end
  img('onda','nc_onda',40,560,1); vis('onda',false)
  local A={{'idle',25,true},{'pisca',25,true},{'fala',24}}; for _,d in ipairs({'L','D','U','R'}) do A[#A+1]={'c'..d,24}; A[#A+1]={'s'..d,24,true} end
  anim('cho','nc_cho',1.12,A); pes('cho',FX,FY,1.12,.8,900)
  local V={{'voa',25,true},{'torre',24},{'seis',30,true}}; for _,d in ipairs({'L','D','U','R'}) do V[#V+1]={'v'..d,24} end
  anim('chv','nc_cho_v',1.12,V); pes('chv',FX,FY,1.12,.8,900); vis('chv',false)
  img('luz','nc_brilho',0,0,1.9); setBlendMode('luz','add'); setProperty('luz.alpha',0); setProperty('luz.color',getColorFromHex('4FD8FF')); anim('aura','nc_aura',2.35,{{'a',14,true}}); setBlendMode('aura','add'); setProperty('aura.alpha',0)
end
function onCreatePost()
  for _,p in ipairs({'timeBar','timeTxt','gf','dad','iconP1','iconP2','healthBar','healthBar.bg'}) do vis(p,false) end
  camOn=getPropertyFromClass('backend.ClientPrefs','data.camZooms')~=false
  setProperty('camZoomingMult',0); setProperty('isCameraOnForcedPos',true); setProperty('skipCountdown',true); setProperty('showRating',false); setProperty('showComboNum',false); setProperty('showCombo',false)
  runHaxeCode('game.camGame.target=null; for(n in game.unspawnNotes) n.noteSplashData.disabled=true; return null;')
  scaleObject('boyfriend',1.0,1.0); bx0=1000-getProperty('boyfriend.width')/2; by0=782-getProperty('boyfriend.height'); setProperty('boyfriend.x',bx0); setProperty('boyfriend.y',by0)
  for i=1,2 do img('ri'..i,'nc_riscos',-60,-260+(i-1)*1240,1,true,0); setProperty('ri'..i..'.alpha',0); setBlendMode('ri'..i,'add') end
  -- telas falsas ficam no mundo, do tamanho exato da camera
  makeLuaSprite('cinza',nil,-160,-90); makeGraphic('cinza',1600,900,'000000'); setProperty('cinza.alpha',0); addLuaSprite('cinza',true)
  img('dial','nc_dialogo',640-260*1.25,360-150*1.25,1.25,true); vis('dial',false); img('bot','nc_botao',640-260*1.25+270*1.25,360-150*1.25+222*1.25,1.25,true); vis('bot',false)
  img('carr','nc_carrega',-160,-90,1.25,true); vis('carr',false); img('barr','nc_barra',-160+440*1.25,-90+580*1.25,1.25,true); vis('barr',false)
  -- o quarto dele e o Studio, por cima de tudo
  img('stu','nc_studio',0,0,1,true); setObjectCamera('stu','other'); vis('stu',false); img('lin','nc_linha',0,0,1,true); setObjectCamera('lin','other'); vis('lin',false)
  img('qua','nc_quarto',0,0,1,true); setObjectCamera('qua','other'); vis('qua',false)
  anim('pc','nc_cho_pc',1,{{'pcA',20,true},{'pcB',22},{'pcC',24}},true); setObjectCamera('pc','other'); vis('pc',false)
  img('cur','mouse',0,0,1,true); setObjectCamera('cur','other'); vis('cur',false)
  -- vida: dez coracoes que vao ficando cinza
  for i=1,10 do for k=0,1 do img('vi'..k..i,'nc_vida'..k,404+(i-1)*47,downscroll and 24 or 648,1,true); setObjectCamera('vi'..k..i,'hud') end end
  setTextFont('scoreTxt','roblox.ttf'); setTextSize('scoreTxt',16); setProperty('scoreTxt.y',downscroll and 74 or 696)
  local yy=downscroll and 12 or 602; makeLuaSprite('cb',nil,14,yy); makeGraphic('cb',400,106,'14161C'); setProperty('cb.alpha',.45); setObjectCamera('cb','hud'); addLuaSprite('cb',true)
  for i=1,4 do for _,k in ipairs({'cn','ct'}) do tex(k..i,'',22,yy+5+(i-1)*24,18,0,'left'); setTextFont(k..i,'chat.ttf'); setTextBorder(k..i,1,'60000000') end end
  local od=0; setObjectOrder('cb',od); for i=1,4 do setObjectOrder('cn'..i,od+1); setObjectOrder('ct'..i,od+2); od=od+2 end
  tex('rat','',0,0,24,448,'center'); setProperty('rat.alpha',0)
  tex('fah','FAAAAAH',90,190,150,1100,'center','FFE14A','hud','bungee.ttf'); setTextBorder('fah',9,'1A1018'); setProperty('fah.alpha',0)
  for i=1,2 do tex('n'..i,({'6','7'})[i],({430,700})[i],230,190,150,'center',({'FFE14A','6FD6FF'})[i],'hud','bungee.ttf'); setTextBorder('n'..i,10,'1A1018'); setProperty('n'..i..'.alpha',0) end
  makeLuaSprite('esc',nil,-400,-300); makeGraphic('esc',2100,1400,'000000'); setScrollFactor('esc',0,0); addLuaSprite('esc',true); pts()
end
function pts() setTextString('scoreTxt',t('sc')..'  '..score..'      '..t('mi')..'  '..misses..'      '..t('ac')..'  '..(hits>0 and string.format('%.1f%%',rating*100) or '--')) end
function onUpdateScore() pts() end
local function clique() setProperty('cur.scale.x',.82); setProperty('cur.scale.y',.82); doTweenX('cx1','cur.scale',1,.16); doTweenY('cy1','cur.scale',1,.16) end
local function cur(x,y,d) doTweenX('cux','cur',x,d,'sineInOut'); doTweenY('cuy','cur',y,d,'sineInOut') end
local function setas(a,d) for i=0,7 do noteTweenAlpha('na'..i,i,a,d,'linear') end; doTweenAlpha('va','scoreTxt',a,d) for i=1,10 do for k=0,1 do doTweenAlpha('v'..k..i,'vi'..k..i,a,d) end end; for i=1,4 do doTweenAlpha('ca'..i,'cn'..i,a,d); doTweenAlpha('cb'..i,'ct'..i,a,d) end; doTweenAlpha('cbb','cb',.45*a,d) end
local EV={
{.02,function() doTweenAlpha('esc','esc',0,.35,'sineOut'); setProperty('camHUD.alpha',0) end},{.1,function() cho('fala',true); zoA=1.12; ax=330 end},{1.62,function() cho('idle') end},{2,function() zoA=1.0 end},{3,function() zoA=1.2; ax=300 end},
{3.8,function() doTweenAlpha('hu','camHUD',1,.5) end},{4,function() zoA=.8; ax=640; pz=.12; treme(.02,.3); clarao(.25); fala('t1','Tree') end},{8,function() ax=560 end},{12,function() ax=720 end},{13,function() fala('t2','Tree') end},{16,function() ax=560 end},{20,function() ax=720 end},{22,function() fala('t3','TREE (real)') end},
{24,function() ax=560; pz=.10; clarao(.2) end},{28,function() ax=720 end},{30,function() fala('t1','Tree') end},{32,function() ax=560 end},{35.62,function() FAH() end},{36,function() ax=720 end},{38,function() fala('t4','Boyfriend') end},{40,function() ax=640; zoA=.86 end},{42,function() zoA=.92 end},{44,function() zoA=1.05 end},{45,function() zoA=1.25 end},
{45.98,function() fase='d'; zoA=zo; setProperty('cinza.alpha',.55); setas(0,.01); for i=1,5 do setProperty('ar'..i..'.animation.paused',true) end; setProperty('cho.animation.paused',true); setProperty('chv.animation.paused',true); setProperty('boyfriend.animation.paused',true) end},
{46.5,function() zo=.8; zoA=.8; ax=640; axx=640; vis('dial',true) end},{47.3,function() vis('cur',true); setProperty('cur.x',980); setProperty('cur.y',760); cur(700,430,.7) end},{47.85,function() cur(800,478,.75) end},{48.35,function() vis('bot',true) end},{48.5,function() clique() end},
{48.75,function() fase='l'; vis('dial',false); vis('bot',false); vis('cur',false); vis('carr',true); vis('barr',true) end},
{50.6,function() abre() end},{51.72,function() vis('carr',false); vis('barr',false); setProperty('cinza.alpha',0); for i=1,5 do setProperty('ar'..i..'.animation.paused',false) end; vis('cho',false); vis('chv',false); setProperty('boyfriend.animation.paused',false); characterDance('boyfriend') end},
{52.0,function() cur(884,170,.42) end},{52.25,function() clique(); vis('caixa',true); vis('lin',true) end},{52.6,function() playAnim('pc','pcB',true) end},{53.2,function() playAnim('pc','pcC',true) end},
{53.52,function() treme(.012,.25); vis('caixa',false); vis('lin',false); vis('chao',false); vis('brinq',false); for i=1,5 do playAnim('ar'..i,'dq',true,false,i*4) end; playAnim('boyfriend','scared',true); setProperty('boyfriend.specialAnim',true); q0=getSongPosition() end},
{54.05,function() fase='q'; velA=1; fecha() end},{54.5,function() fah=1; setProperty('fah.alpha',1); setProperty('fah.angle',7); treme(.02,.4) end},{55.0,function() fala('t5','Tree'); fala('t5','Tree'); fala('t6','TREE (real)'); setas(1,.6) end},
{55.98,function() velA=2.4; clarao(.35); pz=.14; treme(.03,.4); noAr(true); cho('voa',true); ax=720 end},{60,function() ax=560 end},{64,function() ax=720 end},{66,function() playAnim('chv','seis',true); ca='seis'; ultO=getSongPosition()+2500 end},{67,function() seis=1 end},{68,function() seis=nil; ax=560 end},{71.5,function() FAH() end},
{72,function() velA=.35; ax=700; zoA=.98; clarao(.6,'FFBFF2FF'); doTweenAlpha('c2','ceu2',.93,.7); for i=1,2 do doTweenAlpha('e'..i,'est'..i,1,.9) end; doTweenAlpha('au','aura',1,.5); doTweenAlpha('lu','luz',.85,.5); fala('t7','Tree') end},
{76,function() velA=3.2; ax=720; zoA=.82; clarao(.35); treme(.03,.4); doTweenAlpha('c2','ceu2',.62,.5); doTweenAlpha('au','aura',.75,.5); doTweenAlpha('lu','luz',.6,.5) end},{80,function() ax=640 end},{84,function() ax=640; zoA=.86 end},{86,function() velA=4.2 end},
{87.98,function() pousa() end},{92,function() ax=640 end},{93,function() fala('t1','TREE (real)') end},{96,function() zoA=1.12; ax=330; setas(0,.5) end},{96.1,function() noAr(false); cho('fala',true) end},{97.7,function() cho('idle') end},{98.5,function() FAH() end},{99.6,function() fase='x'; doTweenAlpha('esc','esc',1,.6) end}}
local function firma(a) local z=a and 1 or 0; for _,g in ipairs({'ceu','ceu2','est1','est2','ri1','ri2'}) do setScrollFactor(g,z,z) end; for i=1,6 do local k=a and 1 or ({.35,.3,.3,.4,.25,.25})[i]; setScrollFactor('nu'..i,k,k) end; setScrollFactor('brinq',a and 1 or .92,a and 1 or .92) end
function abre() firma(true); ss=1.267; doTweenX('ssx','stu.scale',1.267,.001); tq=1; vis('stu',true); vis('qua',true); vis('pc',true); vis('cur',true); setProperty('cur.x',1180); setProperty('cur.y',560) end
function fecha() tq=3; tq0=getSongPosition() end
local function monitor(e)
  if tq==0 then return end
  local b=bar; local function sv(x) x=math.max(0,math.min(1,x)); return x*x*(3-2*x) end
  if tq<3 then local u=sv((b-50.6)/.55); local w=sv((b-51.35)/.55); ss=1.267*(.8/1.267)^u; ss=ss*(.408/.8)^w
  else local u=math.min(1,(getSongPosition()-tq0)/1500); u=u*u*u; ss=.408*(1.267/.408)^u; if u>=1 then tq=0; ss=nil; firma(false); for _,g in ipairs({'stu','qua','pc','cur','lin'}) do vis(g,false) end; return end end
  -- centro da janela do jogo na tela
  local lz=math.log(ss); local l1,l2,l3=math.log(1.267),math.log(.8),math.log(.408); local vx,vy=(769-800),(422-450); local sx,sy
  if ss>.8 then local k=(l1-lz)/(l1-l2); sx=640-vx*ss*(1-k); sy=360-vy*ss*(1-k) else local k=(l2-lz)/(l2-l3); sx=640; sy=360+(260-360)*k end
  setProperty('stu.scale.x',ss); setProperty('stu.scale.y',ss); updateHitbox('stu'); setProperty('stu.x',sx-800*ss); setProperty('stu.y',sy-450*ss)
  setProperty('lin.scale.x',ss); setProperty('lin.scale.y',ss); updateHitbox('lin'); setProperty('lin.x',sx-800*ss+1284*ss); setProperty('lin.y',sy-450*ss+(178+69-12)*ss)
  local R=ss*1600/816; setProperty('qua.scale.x',R); setProperty('qua.scale.y',R); updateHitbox('qua'); setProperty('qua.x',sx-800*R); setProperty('qua.y',sy-325.5*R)
  setProperty('pc.scale.x',R*1.28); setProperty('pc.scale.y',R*1.28); updateHitbox('pc'); pes('pc',sx+(330-800)*R,sy+(960-325.5)*R,R*1.28,.85,900)
  local m=1010*ss/1280; return m,sx+vx*ss,sy+vy*ss
end
function pousa()
  fase='p'; velA=0; vel=0; clarao(.4); treme(.05,.6); pz=.16; noAr(false); cho('idle',true); vis('chao',true); vis('brinq',true); ax=560; zoA=.8
  doTweenAlpha('c2','ceu2',0,.3); for i=1,2 do doTweenAlpha('e'..i,'est'..i,0,.3); setProperty('ri'..i..'.alpha',0) end; doTweenAlpha('au','aura',0,.6); doTweenAlpha('lu','luz',0,.6)
  for i,a in ipairs(ARV) do local y=a[2]-520*.85*a[3]/.62; setProperty('ar'..i..'.x',a[1]-360*.85*a[3]/.62); setProperty('ar'..i..'.y',y-900-i*90); doTweenY('arq'..i,'ar'..i,y,.35+i*.07,'quadIn'); playAnim('ar'..i,a[4],true,false,a[5]); setProperty('ar'..i..'.angle',0) end
  for i=1,5 do vis('la'..i,false) end; for i,n in ipairs(NUV) do setProperty('nu'..i..'.x',n.x); setProperty('nu'..i..'.y',n.y) end
  setProperty('boyfriend.x',bx0); setProperty('boyfriend.y',by0); setProperty('boyfriend.angle',0)
  vis('onda',true); setProperty('onda.scale.x',.2); setProperty('onda.scale.y',.2); setProperty('onda.alpha',1); doTweenX('ox','onda.scale',2.2,.6,'quadOut'); doTweenY('oy','onda.scale',1.5,.6,'quadOut'); doTweenAlpha('oa','onda',0,.6)
end
local function empurra(z,x,y,a,h) if camOn then pz=math.min(.12,pz*.5+z); px=px*.4+x; py=py*.4+y; pa=a; hz=math.min(.045,hz*.5+h) end end
function opponentNoteHit(id,d,ty,su)
  local ms=getSongPosition(); ultO=ms; if su then longO=ms; return end
  ultD=d; local v=fase=='q'; if v then playAnim('chv','v'..SG[d],true); ca='v'..SG[d] else noAr(false); playAnim('cho','c'..SG[d],true); ca='c'..SG[d] end
  empurra(v and .05 or .035,DX[d]*22,DY[d]*16,(d==0 and -1 or d==3 and 1 or pa>0 and -.4 or .4)*(v and 1.4 or .7),.014); treme(v and .006 or .003,.13)
end
local RN={sick={'+1000 AURA','7DE3FF'},good={'+100 AURA','9BFF8A'},bad={'-100 AURA','FFD23C'},shit={'-1000 AURA','FF6A5A'}}
local function pop(s,c) setTextString('rat',s); setTextColor('rat',c); cancelTween('rf'); cancelTween('rs'); setProperty('rat.alpha',1); setProperty('rat.scale.x',1.25); setProperty('rat.scale.y',1.25); doTweenX('rs','rat.scale',1,.16,'quadOut'); doTweenY('rs2','rat.scale',1,.16,'quadOut'); doTweenAlpha('rf','rat',0,.7,'quadIn') end
function goodNoteHit(id,d,ty,su) if su then return end; ultB=getSongPosition(); empurra(.022,DX[d]*14,DY[d]*10,pa*.5+DX[d]*.35,.010); local r=RN[getPropertyFromGroup('notes',id,'rating') or '']; if r then pop(r[1]..(combo>4 and '  x'..combo or ''),r[2]) end end
function noteMiss() pop('-10000 AURA','FF4A5A') end
function onUpdatePost(e)
  e=e*(playbackRate or 1); if inGameOver then return end
  local ms=getSongPosition(); bar=ms/(stepCrochet*16)
  while EV[ei] and bar>=EV[ei][1] do EV[ei][2](); ei=ei+1 end
  local bt=ms/crochet
  -- coracao: canta, segura a nota, e volta pra danca no tempo certo
  if fase=='p' or fase=='x' then
    if getProperty('chv.visible') and ca=='torre' and ms>ultO then noAr(false); cho('idle',true) end
    if getProperty('cho.visible') and ca~='fala' then
      if ca:sub(1,1)=='c' and getProperty('cho.animation.curAnim.finished') and ms-longO<150 then cho('s'..SG[ultD])
      elseif ms-ultO>400 or (ca:sub(1,1)=='s' and ms-longO>=150) then local c=math.floor(bt/2); local a=c%3==2 and 'pisca' or 'idle'; if ca~=a then cho(a) end; setProperty('cho.animation.curAnim.curFrame',math.floor((bt%2)*10)%20) end
    end
  elseif fase=='q' then if ms-ultO>420 and ca~='voa' and getProperty('chv.visible') then cho('voa',true) end end
  -- FAAAH e 6 7
  if getProperty('fah.alpha')>0 then fah=fah-e*1.05; setProperty('fah.alpha',math.max(0,math.min(1,fah*2.2))); local k=1+.35*math.max(0,fah)^3; setProperty('fah.scale.x',k); setProperty('fah.scale.y',k*(1+.25*math.sin(ms*.09)*fah)); setProperty('fah.x',90+math.random(-9,9)*fah); setProperty('fah.y',190+math.random(-9,9)*fah) end
  for i=1,2 do local on=seis and 1 or 0; setProperty('n'..i..'.alpha',getProperty('n'..i..'.alpha')+(on-getProperty('n'..i..'.alpha'))*math.min(1,e*16)); setProperty('n'..i..'.y',230+60*math.sin(bt*math.pi*2+(i-1)*math.pi)) end
  if fase=='l' then local u=math.min(1,(bar-48.8)/1.5); u=u<.99 and 1-(1-u)^2.2 or .99; u=math.min(.99,u); setProperty('barr.scale.x',1.25*math.max(.03,u)); updateHitbox('barr'); setProperty('barr.x',-160+440*1.25) end
  if fase=='l' and bar>=51.72 then fase='s' end
  -- queda: tudo sobe
  vel=vel+(velA-vel)*math.min(1,e*2.2)
  if fase=='q' or fase=='s' then
    local s=ms/1000
    for i,n in ipairs(NUV) do local y=getProperty('nu'..i..'.y')-vel*n.v*620*e; if y<-520 then y=1100+math.random(0,260); setProperty('nu'..i..'.x',math.random(-420,1300)) end; setProperty('nu'..i..'.y',y) end
    for i=1,2 do local y=getProperty('ri'..i..'.y')-vel*900*e; if y<-1500 then y=y+2480 end; setProperty('ri'..i..'.y',y); setProperty('ri'..i..'.alpha',math.min(.42,math.max(0,(vel-.6)*.2))); local z=getProperty('est'..i..'.y')-(20+vel*60)*e; if z<-1810 then z=z+3100 end; setProperty('est'..i..'.y',z) end
    if fase=='q' then
      for i,l in ipairs(LAS) do vis('la'..i,true); l.y=l.y-vel*l.v*330*e; if l.y<-520 then l.y=1150+math.random(0,500); l.x=math.random(-320,1420) end; setProperty('la'..i..'.x',l.x); setProperty('la'..i..'.y',l.y); setProperty('la'..i..'.angle',getProperty('la'..i..'.angle')+e*(i%2==0 and 60 or -45)) end
      for i,a in ipairs(ARV) do local k=a[3]/.62; local tx=({-40,300,640,980,1320})[i]+60*math.sin(s*.9+i*1.7); local ty=({300,90,40,110,320})[i]+90*math.sin(s*1.15+i*2.1); local x,y=getProperty('ar'..i..'.x'),getProperty('ar'..i..'.y'); setProperty('ar'..i..'.x',x+(tx-306*k-x)*math.min(1,e*1.6)); setProperty('ar'..i..'.y',y+(ty-238*k-y)*math.min(1,e*1.6)) end
      pes('chv',300+26*math.sin(s*1.7),700+34*math.sin(s*2.3),1.12,.8,900); setProperty('chv.angle',6*math.sin(s*1.3))
      local f=math.min(1,(ms-q0)/900); setProperty('boyfriend.x',bx0-40*f+22*math.sin(s*1.5+1)*f); setProperty('boyfriend.y',by0-170*f+30*math.sin(s*2.1)*f); setProperty('boyfriend.angle',f*9*math.sin(s*1.9))
      setProperty('aura.x',bx0-40+getProperty('boyfriend.width')/2-168*2.35+22*math.sin(s*1.5+1)); setProperty('aura.y',by0-170+30*math.sin(s*2.1)+getProperty('boyfriend.height')-432*2.35+110); setProperty('luz.x',bx0-40+getProperty('boyfriend.width')/2-486); setProperty('luz.y',by0-170+getProperty('boyfriend.height')/2-486)
      local pl=1+.05*math.max(0,1-(bt%1)*2.5); setProperty('luz.scale.x',1.9*pl); setProperty('luz.scale.y',1.9*pl)
    end
  end
  -- setas balancam no vento da queda (devagar, da pra jogar)
  if bar>=55 and bar<90 then local a=math.min(1,math.max(0,(bar-56)/2))*math.min(1,math.max(0,88-bar)); if not sx0 then sx0={}; sy0={}; for i=0,7 do sx0[i]=getPropertyFromGroup('strumLineNotes',i,'x'); sy0[i]=getPropertyFromGroup('strumLineNotes',i,'y') end end
    for i=0,7 do setPropertyFromGroup('strumLineNotes',i,'x',sx0[i]+a*12*math.sin(ms*.0021+i*.7)); setPropertyFromGroup('strumLineNotes',i,'y',sy0[i]+a*10*math.sin(ms*.0032+i*.9)) end end
  local hp=getHealth()/2*10; for i=1,10 do local on=(i-.5)<=hp; vis('vi0'..i,on); vis('vi1'..i,not on); local k=1+((on and hp<3) and .16*math.max(0,1-(bt%1)*3) or 0); setProperty('vi0'..i..'.scale.x',k); setProperty('vi0'..i..'.scale.y',k) end
  local sx=getPropertyFromGroup('playerStrums',0,'x') or 732; setProperty('rat.x',sx); setProperty('rat.y',downscroll and 510 or 176)
  -- camera
  local function volta(v,k) return v*math.exp(-e*k) end; pz=volta(pz,7); px=volta(px,5.5); py=volta(py,5.5); pa=volta(pa,6); hz=volta(hz,8); shT=math.max(0,shT-e); local sh=shA*math.max(0,shT/shD)
  local congela=fase=='d' or fase=='l' or fase=='s'
  if congela then pz,px,py,pa,hz=0,0,0,0,0 end
  for i,v in ipairs({pz,px,py,pa,hz}) do cm[i]=cm[i]+(v-cm[i])*(1-math.exp(-e*34)) end
  zo=zo+(zoA-zo)*math.min(1,e*2.6); axx=axx+(ax-axx)*math.min(1,e*2.6)
  local dr=(fase=='q' and bar>=56 or fase=='p' and bar>=8 and bar<44 or bar>=88 and bar<96) and 1 or 0; local b=dr*math.max(0,1-(bt%1)*3)*.018
  local z=zo+cm[1]*zo+b+sh*1.6; local X,Y=axx,360; if zo>.9 then Y=360+(470-360)*math.min(1,(zo-.8)/.4) end
  if fase=='d' then z=zo; end
  local m,vx,vy=monitor(e)
  if m then setProperty('camGame.zoom',.8*m); setProperty('camGame.angle',0); setProperty('camGame.flashSprite.scaleX',1); setProperty('camGame.flashSprite.scaleY',1); setProperty('camGame.scroll.x',-(vx-640)/(.8*m)+(sh>0 and math.random(-9,9)*sh*60 or 0)); setProperty('camGame.scroll.y',-(vy-360)/(.8*m)); setProperty('camHUD.zoom',1); return end
  setProperty('camGame.zoom',z); setProperty('camGame.angle',cm[4]); do local k=1+math.abs(cm[4])*.032; setProperty('camGame.flashSprite.scaleX',k); setProperty('camGame.flashSprite.scaleY',k) end setProperty('camHUD.zoom',1+cm[5]+b*.7)
  setProperty('camGame.scroll.x',X+cm[2]-640+(sh>0 and (math.random()*2-1)*sh*1280 or 0)); setProperty('camGame.scroll.y',Y+cm[3]-360+(sh>0 and (math.random()*2-1)*sh*720 or 0))
end
function onGameOverStart() setProperty('camGame.flashSprite.scaleX',1); setProperty('camGame.flashSprite.scaleY',1); setProperty('camGame.angle',0); setProperty('camHUD.zoom',1); for _,g in ipairs({'stu','qua','pc','cur','lin'}) do vis(g,false) end end
function onDestroy() setPropertyFromClass('openfl.Lib','application.window.title','SUBSTITUTE') end
local pagou=false
function onEndSong()
  if not botPlay and not pagou and not getProperty('practiceMode') then pagou=true
    local a=rating or 0; local g=(a>=.95 and 167) or (a>=.90 and 110) or (a>=.80 and 67) or 25; g=math.floor(g*(difficultyName=='Hard' and 1.5 or 1)); if misses==0 and hits>20 then g=g+30; unlockAchievement('sub_admin') end
    initSaveData('substitute'); setDataFromSave('substitute','rbx',(tonumber(getDataFromSave('substitute','rbx',0)) or 0)+g); flushSaveData('substitute') end
end
