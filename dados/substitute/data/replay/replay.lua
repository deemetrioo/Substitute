luaDebugMode=false
-- Replay: ela refaz ele de novo e de novo. o meio e um filme (videos/subst_replay.mp4) com os dois cantando por cima.
local L='en'
local T={
en={at="ATTEMPT",l1="hey! you're early.",l2="no. his voice was lower.",l3="almost.",l4="why do you keep stopping me?",l5="he never said that.",l6="i can feel it when you press it.",l7="where did you think they went?",l8="we are all here.",l9="...hi.",sv="SAVED",sc="Score",mi="Misses",ac="Accuracy"},
pt={at="TENTATIVA",l1="ei! você chegou cedo.",l2="não. a voz dele era mais grave.",l3="quase.",l4="por que você sempre me interrompe?",l5="ele nunca disse isso.",l6="eu sinto quando você aperta.",l7="pra onde você achou que eles iam?",l8="estamos todos aqui.",l9="...oi.",sv="SALVO",sc="Pontos",mi="Erros",ac="Precisão"},
es={at="INTENTO",l1="¡hey! llegaste temprano.",l2="no. su voz era más grave.",l3="casi.",l4="¿por qué siempre me detienes?",l5="él nunca dijo eso.",l6="lo siento cuando lo presionas.",l7="¿a dónde creías que iban?",l8="estamos todos aquí.",l9="...hola.",sv="GUARDADO",sc="Puntos",mi="Fallos",ac="Precisión"},
fr={at="ESSAI",l1="hé ! tu es en avance.",l2="non. sa voix était plus grave.",l3="presque.",l4="pourquoi tu m'arrêtes toujours ?",l5="il n'a jamais dit ça.",l6="je le sens quand tu appuies.",l7="où croyais-tu qu'ils allaient ?",l8="nous sommes tous là.",l9="...salut.",sv="ENREGISTRÉ",sc="Score",mi="Ratés",ac="Précision"},
de={at="VERSUCH",l1="hey! du bist früh dran.",l2="nein. seine Stimme war tiefer.",l3="fast.",l4="warum hältst du mich immer an?",l5="das hat er nie gesagt.",l6="ich spüre es, wenn du drückst.",l7="was dachtest du, wo sie hingehen?",l8="wir sind alle hier.",l9="...hi.",sv="GESPEICHERT",sc="Punkte",mi="Fehler",ac="Genauigkeit"},
it={at="TENTATIVO",l1="ehi! sei in anticipo.",l2="no. la sua voce era più bassa.",l3="quasi.",l4="perché continui a fermarmi?",l5="lui non l'ha mai detto.",l6="lo sento quando premi.",l7="dove pensavi che andassero?",l8="siamo tutti qui.",l9="...ciao.",sv="SALVATO",sc="Punti",mi="Errori",ac="Precisione"},
ru={at="ПОПЫТКА",l1="привет! ты рано.",l2="нет. его голос был ниже.",l3="почти.",l4="почему ты меня останавливаешь?",l5="он никогда так не говорил.",l6="я чувствую, когда ты нажимаешь.",l7="куда, ты думала, они деваются?",l8="мы все здесь.",l9="...привет.",sv="СОХРАНЕНО",sc="Очки",mi="Промахи",ac="Точность"}}
local function t(k) return (T[L] or T.en)[k] or T.en[k] end
local bar,ei,vez=0,1,0
local V0,V1=43,72            -- filme
local DU={{51,59},{63,69}}   -- dueto dentro do filme
local torto=false
local pagou,foi,fim,video=false,false,false,false
local zo,zoA,cx,ax=1,1,640,640
local ult={ele=-9999,ela=-9999}
local num=1
local travado=false
local sy=0
local cap,capN,capT,capD='',0,0,3
local SG={[0]='L','D','U','R'}
local SN={[0]='LEFT','DOWN','UP','RIGHT'}
local function tex(tag,s,x,y,sz,w,al,cor,cam) makeLuaText(tag,s,w or 0,x,y); setTextFont(tag,'roblox.ttf'); setTextSize(tag,sz); setTextAlignment(tag,al or 'center'); setTextColor(tag,cor or 'FFFFFF'); setTextBorder(tag,2,'000000'); setObjectCamera(tag,cam or 'hud'); setProperty(tag..'.antialiasing',true); addLuaText(tag,true) end
local function vis(g,b) setProperty(g..'.visible',b) end
function onCreate()
  local op=getModSetting('language'); L=({['Português']='pt',['Español']='es',['Français']='fr',['Deutsch']='de',['Italiano']='it',['Русский']='ru'})[op] or 'en'
  setPropertyFromClass('openfl.Lib','application.window.title','SUBSTITUTE - Replay'); setPropertyFromClass('flixel.FlxG','mouse.visible',false)
  makeLuaSprite('fu','subst/rp_fundo',-100,-56); scaleObject('fu',1/1.3,1/1.3); addLuaSprite('fu')
  for i=1,3 do makeLuaSprite('pi'..i,'subst/rp_pilha'..i,-100,-56); setProperty('pi'..i..'.alpha',.001); addLuaSprite('pi'..i) end
end
function onCreatePost()
  for _,p in ipairs({'timeBar','timeTxt','gf','iconP1','iconP2'}) do vis(p,false) end
  setProperty('camZoomingMult',0); setProperty('isCameraOnForcedPos',true); setProperty('skipCountdown',true); setProperty('showRating',false); setProperty('showComboNum',false); setProperty('showCombo',false)
  setProperty('dad.alpha',.001)
  makeLuaSprite('pt',nil,-150,-100); makeGraphic('pt',1600,950,'000000'); addLuaSprite('pt',true); setProperty('pt.alpha',1)
  for _,k in ipairs({'ele','ela'}) do makeAnimatedLuaSprite('d_'..k,'subst/rpd_'..k,k=='ele' and 170 or 630,k=='ele' and 40 or 20); addAnimationByPrefix('d_'..k,'idle','idle_',16,true); for _,d in ipairs({'L','D','U','R'}) do addAnimationByPrefix('d_'..k,'c'..d,'c'..d..'_',24,false) end; playAnim('d_'..k,'idle',true); scaleObject('d_'..k,1.25,1.25); setProperty('d_'..k..'.alpha',.001); setScrollFactor('d_'..k,0,0); addLuaSprite('d_'..k,true); setObjectOrder('d_'..k,getObjectOrder('noteGroup')) end
  makeLuaSprite('br',nil,-150,-100); makeGraphic('br',1600,950,'FFFFFF'); setProperty('br.alpha',0); addLuaSprite('br',true)
  tex('at','',340,downscroll and 640 or 30,30,600,'center','FFFFFF'); tex('at2','',340,downscroll and 612 or 68,17,600,'center','8FA3C8')
  tex('cap','',140,downscroll and 172 or 556,30,1000,'center','FFFFFF'); setTextBorder('cap',3,'000000')
  tex('rat','',0,0,22,448,'center'); setTextFont('scoreTxt','roblox.ttf'); setTextSize('scoreTxt',16); setProperty('camHUD.alpha',0); pts()
  runHaxeCode("for(n in game.unspawnNotes) n.noteSplashData.disabled=true;")
  initSaveData('substitute'); local sk=getDataFromSave('substitute','usa_vidro',false)==true and 'mente' or nil
  if sk then for i=0,7 do setPropertyFromGroup('strumLineNotes',i,'texture','noteSkins/'..sk) end; for i=0,getProperty('unspawnNotes.length')-1 do setPropertyFromGroup('unspawnNotes',i,'texture','noteSkins/'..sk) end end
end
function pts() setTextString('scoreTxt',t('sc')..'  '..score..'      '..t('mi')..'  '..misses..'      '..t('ac')..'  '..(hits>0 and string.format('%.1f%%',rating*100) or '--')) end
function onUpdateScore() pts() end
local function fala(q,s,d) cap=t(s); capN=-1; capT=0; capD=d or 3; setTextColor('cap',q=='ele' and 'FFD23C' or (q=='ela' and 'FF8AD0' or 'FFFFFF')) end
local function rotulo(n,c) num=n; setTextString('at',t('at')..' '..string.format('%03d',n)); setTextColor('at',c or 'FFFFFF') end
local function pilha(i) for k=1,3 do cancelTween('pi'..k); doTweenAlpha('pi'..k,'pi'..k,k==i and 1 or 0.001,.25) end end
local function apaga(p) playAnim('dad','cai',true); setProperty('dad.specialAnim',true); playAnim('boyfriend','aperta',true); setProperty('boyfriend.specialAnim',true); runTimer('some',.42); if p then pilha(p) end; setTextColor('at','FF5A5A') end
local function monta(n,c) cancelTimer('some'); vis('dad',true); setProperty('dad.alpha',1); playAnim('dad','cai',true,true); setProperty('dad.specialAnim',true); rotulo(n,c) end
local function duo(v) for _,k in ipairs({'ele','ela'}) do setProperty('d_'..k..'.alpha',v and 1 or .001) end end
local function clarao(a,d) cancelTween('br'); setProperty('br.alpha',a); doTweenAlpha('br','br',0,d,'quadOut') end
function criaVideo()
  runHaxeCode([[ var v=game.startVideo('subst_replay',true,false,false,false); setVar('rpv',v);
    if(v!=null){ v.cameras=[game.camGame]; v.scrollFactor.set(0,0); game.remove(v); game.insert(game.members.indexOf(game.modchartSprites==null?game.getLuaObject('d_ele'):game.getLuaObject('d_ele')),v); v.alpha=0.001; } ]])
end
function tocaVideo() video=true
  runHaxeCode([[ var v=getVar('rpv'); if(v!=null) v.alpha=1; ]]); vis('boyfriend',false); vis('dad',false); vis('fu',false); for i=1,3 do vis('pi'..i,false) end; setProperty('pt.alpha',0)
end
function tiraVideo() if not video then return end; video=false; runHaxeCode([[ var v=getVar('rpv'); setVar('rpv',null); if(v!=null){ v.visible=false; game.remove(v); try{ v.destroy(); }catch(e:Dynamic){} } game.videoCutscene=null; ]]) end
local M={lv=0,am=1,bx=960,bh=0,bw=200}      -- mare: nivel, onda, e um pico que anda
local Mq={lv=0,am=1,bx=960,bh=0,bw=200}
local Mv={lv=2,am=2,bx=2,bh=2,bw=2}
local mareOn=false
local av={}
local lado=1
local function mare(o,v) if o.lv and mareOn then if math.abs(o.lv-M.lv)>.3 then lado=-lado; for i=1,96 do local b=lado>0 and (i-1)/95 or 1-(i-1)/95; av[i]=av[i]+(o.lv>M.lv and 900 or -500)*math.exp(-b*b*9) end end end; for k,x in pairs(o) do Mq[k]=x; Mv[k]=v or 2 end end
local function mareJa(o) for k,x in pairs(o) do Mq[k]=x; M[k]=x end end
-- agua: 96 colunas ligadas por molas. anda pros lados, bate na borda, volta, e espirra
local NA=96
local ay={}
for i=1,NA do ay[i]=-80; av[i]=0 end
local GT={}
for i=1,10 do GT[i]={x=0,y=-999,vx=0,vy=0,r=0} end
local gi=0
local PX={}
local function gota(x,y,vx,vy,r) gi=gi%10+1; local g=GT[gi]; g.x,g.y,g.vx,g.vy,g.r=x,y,vx,vy,r end
local function altura(x) return ay[math.max(1,math.min(NA,math.floor(x/1280*(NA-1)+1.5)))] end
local function bate(x,f,larg) local c=x/1280*(NA-1)+1; larg=larg or 3; for i=1,NA do local d=(i-c)/larg; if d>-3 and d<3 then av[i]=av[i]-f*math.exp(-d*d)*(1-.9*d*d) end end end
local function espirra(x,f) bate(x,f,2.6); local h=altura(x); if h>8 then for i=1,(lowQuality and 1 or 3) do local s=(math.random()-.5); gota(x+s*50,h+4,s*420,(260+math.random()*260)*math.min(1.4,f/420),5+math.random()*8) end end end
local function aguaPasso(e)
  e=math.min(e,.05); local alvo=M.lv*720; local n=e>.024 and 3 or 2; local dt=e/n
  for _=1,n do
    -- a agua entra por um lado: a borda puxa e o resto vem atras em onda
    for i=1,NA do
      local l=ay[i-1] or ay[i]; local r=ay[i+1] or ay[i]
      local x=(i-1)/(NA-1); local b=lado>0 and x or 1-x
      local al=alvo+720*M.bh*math.exp(-((x*1280-M.bx)/M.bw)^2)+720*M.am*.030*math.sin(x*7.0-bar*2*3.1416*.5*lado)*math.min(1,math.max(0,M.lv*6))
      local puxa=(al-ay[i])*(9+34*math.exp(-b*b*7))
      av[i]=av[i]+((l+r-2*ay[i])*2600+puxa-av[i]*1.35)*dt
    end
    for i=1,NA do ay[i]=ay[i]+av[i]*dt end
    -- alisa um tico pra nao serrilhar
    local p=ay[1]; for i=2,NA-1 do local c=ay[i]; ay[i]=c+(p+ay[i+1]-2*c)*.05; p=c end
  end
  for i=1,NA do local v=math.floor(math.max(0,math.min(1,(ay[i]+360)/1440))*65535+.5); PX[i]=math.floor(v/256)*65536+(v%256)*256 end
  local ar={}
  for i=1,10 do local g=GT[i]; if g.y>-900 then g.vy=g.vy-1150*e; g.x=g.x+g.vx*e; g.y=g.y+g.vy*e; if g.vy<0 and g.y<altura(g.x)-4 then bate(g.x,60+g.r*9,1.4); g.y=-999 end; if g.y<-60 then g.y=-999 end end
    ar[#ar+1]=g.x+.001; ar[#ar+1]=g.y+.001; ar[#ar+1]=g.r+.001; ar[#ar+1]=1-math.min(.35,math.abs(g.vy)/1600)+.0001 end
  runHaxeFunction('mareU',{getSongPosition()/1000+.0001,PX,ar})
end
local function mareLiga(v) if not shadersEnabled then return end; mareOn=v; if v then for i=1,NA do ay[i]=-80; av[i]=0 end end
  runHaxeCode(v and [==[ if(getVar('mrs')==null){ var b=new openfl.display.BitmapData(96,1,false,0); setVar('mrb',b); for(k in ['mare','mare2']){ var s=game.createRuntimeShader(k); s.setSampler2D('agua',b); setVar('m_'+k,s); setVar('f_'+k,new ShaderFilter(s)); } setVar('mrs',1); }
    function mareU(t,p,g){ var b=getVar('mrb'); for(i in 0...96) b.setPixel(i,0,p[i]); for(k in ['m_mare','m_mare2']){ var s=getVar(k); s.setFloat('tm',t); s.setSampler2D('agua',b); for(i in 0...10) s.setFloatArray('g'+(i+1),[g[i*4],g[i*4+1],g[i*4+2],g[i*4+3]]); } }
    game.camHUD.filters=[getVar('f_mare')]; game.camGame.filters=[getVar('f_mare2')]; return null; ]==] or "game.camHUD.filters=[]; game.camGame.filters=[]; return null;") end
function pulsoM(v) for i=1,3 do espirra(200+math.random()*900,700) end end
local EV={
{.1,function() doTweenAlpha('pt','pt',0,3.5,'sineInOut'); setTextString('at2','run: rebuild(him)') end},{2,function() doTweenAlpha('hu','camHUD',1,1) end},
{3.75,function() monta(1) end},{4.4,function() fala('ele','l1') end},
{5.9,function() ax=700 end},{8,function() ax=580 end},{10,function() ax=690 end},
{11,function() fala('ela','l2') end},{11.55,function() apaga(1) end},{11.8,function() monta(2) end},{12,function() ax=580; zoA=1.03 end},{14,function() ax=700 end},{16,function() ax=580 end},{18,function() ax=700 end},
{20,function() ax=600; zoA=1.09 end},{20.6,function() fala('ela','l3') end},{21.5,function() travado=true end},{22,function() travado=false; apaga(2); zoA=1 end},
{23.7,function() setProperty('dad.color',getColorFromHex('8C98B8')); setProperty('fu.color',getColorFromHex('8C98B8')); for i=1,3 do setProperty('pi'..i..'.color',getColorFromHex('8C98B8')) end; monta(17) end},
{25,function() ax=690 end},{26,function() ax=590 end},{27.95,function() apaga(3); ax=640 end},
{28.6,function() torto=true; setProperty('dad.idleSuffix','P'); monta(46,'FFB0B0'); zoA=1.10; ax=600 end},{29.4,function() fala('ele','l4',3.4) end},{31.9,function() fala('ela','l5') end},{34.4,function() fala('ele','l6',3.6); zoA=1.18; ax=560 end},{35.2,function() playAnim('boyfriend','medo',true); setProperty('boyfriend.specialAnim',true) end},{36.9,function() ax=640; zoA=1.05 end},
{37.6,function() apaga() end},{37.8,function() torto=false; setProperty('dad.idleSuffix',''); setProperty('dad.color',getColorFromHex('FFFFFF')); setProperty('fu.color',getColorFromHex('FFFFFF')); for i=1,3 do setProperty('pi'..i..'.color',getColorFromHex('FFFFFF')) end; monta(71) end},
{38.55,function() apaga() end},{38.8,function() monta(118) end},{39.55,function() apaga() end},{39.8,function() monta(233) end},{40.55,function() apaga() end},{40.8,function() monta(390) end},{41.5,function() apaga(); zoA=1.12 end},
{42,function() cancelTween('pt'); setProperty('pt.alpha',1); setTextString('at',''); setTextString('at2',''); criaVideo(); doTweenAlpha('hu','camHUD',.35,.3) end},
{42.92,function() runHaxeCode('var v=getVar("rpv"); if(v!=null) v.play(); return null;') end},
{43,function() sy=.55; zo=1; zoA=1; cx=640; ax=640; tocaVideo(); doTweenAlpha('hu','camHUD',1,.4); mareJa({lv=0,bh=0}); mareLiga(true) end},
{44,function() mare({lv=.16},.8) end},{44.6,function() mareJa({bx=980,bw=190}); mare({bh=.80},1.6) end},{45.6,function() mare({bx=700,bh=.55},1.3) end},{46.4,function() mare({bh=0,lv=.13},2) end},{47,function() mareJa({bx=760,bw=120}); mare({bh=.86,bx=1110},1.5) end},{47.9,function() mare({bh=0},3) end},
{48.55,function() pulsoM(.10) end},{48.85,function() pulsoM(.10) end},{49.1,function() pulsoM(.10) end},{49.4,function() pulsoM(.12) end},{49.65,function() pulsoM(.12) end},{50,function() pulsoM(.16) end},{50.6,function() mare({lv=1.25},7) end},
{51,function() duo(true); mare({lv=.12},2.6) end},{52.8,function() mareJa({bx=930,bw=240}); mare({bh=.85},4) end},{53.3,function() mare({bh=0},2.2) end},{54.55,function() mare({lv=1.30},4.5) end},{57.9,function() mare({lv=.12},3) end},{58.6,function() mare({lv=1.25},7) end},{59,function() duo(false); mare({lv=.10},2) end},{61,function() mare({lv=.42},.9) end},{60.2,function() fala('ele','l7',3.4) end},{62.22,function() mareJa({lv=0,bh=0}) end},{62.3,function() fala('','l8',2.2) end},{62.75,function() mare({lv=1.25},9) end},
{63,function() duo(true); mare({lv=.18,am=1.7},2.2) end},{64.4,function() mareJa({bx=960,bw=300}); mare({bh=.80},3) end},{65,function() mare({bh=0},2) end},{65.9,function() mare({lv=1.30},5) end},{68.95,function() duo(false); mare({lv=.6},3) end},{69.6,function() mare({lv=-.15,am=0},.9) end},{69.2,function() doTweenAlpha('hu','camHUD',.55,1.5) end},
{71.9,function() doTweenAlpha('hu','camHUD',0,.05) end},
{72,function() tiraVideo(); mareLiga(false); duo(false); setProperty('pt.alpha',1); for i=1,3 do setProperty('pi'..i..'.alpha',.001) end; vis('fu',true); vis('dad',true); setProperty('dad.alpha',1); vis('boyfriend',true) end},
{72.5,function() setProperty('pt.alpha',0); clarao(1,1.6); rotulo(391,'9BFFB0'); doTweenAlpha('hu','camHUD',1,.8); playAnim('dad','idle',true) end},
{73.3,function() fala('ele','l1') end},{75,function() ax=690 end},{77,function() ax=600 end},{79,function() ax=690 end},{80,function() ax=590; zoA=1.10 end},{81,function() zoA=1.16; ax=560 end},{82,function() zoA=1.22 end},
{82.9,function() fala('ela','l9',2.4); ax=660; zoA=1.08 end},{83.6,function() setTextString('at',t('sv')); setTextColor('at','9BFFB0') end},{83.8,function() doTweenAlpha('pt','pt',1,.9) ; doTweenAlpha('hu','camHUD',0,1.2) end}}
function onSongStart() rotulo(0); setTextString('at','') end
local function canta(k,d) if getSongPosition()>ult[k]-100 then playAnim('d_'..k,'c'..SG[d],true) end; ult[k]=getSongPosition() end
function opponentNoteHit(id,d,ty,su) if su then ult.ele=getSongPosition(); return end; if video then canta('ele',d); if mareOn then espirra((getPropertyFromGroup('opponentStrums',d,'x') or 100)+56,300) end elseif torto then playAnim('dad','sing'..SN[d]..'P',true); setProperty('dad.holdTimer',0) end; if travado then cameraShake('game',.004,.08) end end
local RN={sick={'ADMIN!','7DE3FF'},good={'PRO','9BFF8A'},bad={'NOOB','FFD23C'},shit={'OOF','FF6A5A'}}
function goodNoteHit(id,d,ty,su) if su then ult.ela=getSongPosition(); return end; if video then canta('ela',d); if mareOn then espirra((getPropertyFromGroup('playerStrums',d,'x') or 800)+56,430) end end; local r=RN[getPropertyFromGroup('notes',id,'rating') or '']; if r then setTextString('rat',r[1]..(combo>4 and '  '..combo or '')); setTextColor('rat',r[2]); cancelTween('rf'); setProperty('rat.alpha',1); doTweenAlpha('rf','rat',0,.55,'quadIn') end end
function onUpdatePost(e)
  e=e*(playbackRate or 1)
  if inGameOver then return end
  local ms=getSongPosition(); bar=ms/(stepCrochet*16)
  while EV[ei] and bar>=EV[ei][1] do EV[ei][2](); ei=ei+1 end
  if cap~='' then capT=capT+e; local n=math.floor(capT*30); if n~=capN then capN=n; local o,c={},0; for ch in cap:gmatch('[%z\1-\127\194-\244][\128-\191]*') do c=c+1; if c<=n then o[#o+1]=ch end end; setTextString('cap',table.concat(o)) end; if capT>capD then cap=''; setTextString('cap','') end end
  if video then for _,k in ipairs({'ele','ela'}) do if ms-ult[k]>380 and getProperty('d_'..k..'.animation.curAnim.name')~='idle' then playAnim('d_'..k,'idle',true) end end
    sy=sy+e; if sy>1 then sy=0; local alvo=math.floor(ms-V0*stepCrochet*16); runHaxeCode('var v=getVar("rpv"); if(v!=null){ var b=v.videoSprite.bitmap; if(b!=null){ var a=Std.parseFloat(""+b.time); setVar("rpd",a-'..alvo..'); if(Math.abs(a-'..alvo..')>140) b.position=('..alvo..')/58000.0; } }') end end
  if mareOn then for k,x in pairs(Mq) do M[k]=M[k]+(x-M[k])*math.min(1,e*Mv[k]) end; aguaPasso(e) end
  local sx=getPropertyFromGroup('playerStrums',0,'x') or 732; setProperty('rat.x',sx); setProperty('rat.y',downscroll and 510 or 172)
  zo=zo+(zoA-zo)*math.min(1,e*1.6); cx=cx+(ax-cx)*math.min(1,e*2.4); if video then zo=1; cx=640 end
  local b=(bar>=4 and bar<22 or bar>=38 and bar<41.7 or bar>=73 and bar<80) and math.max(0,1-(bar*4%1)*3)*.010 or 0
  local z=math.max(zo+b,1); setProperty('camGame.zoom',z); local m=math.max(0,(640-640/z)+60); setProperty('camGame.scroll.x',math.max(-m,math.min(m,cx-640))); setProperty('camGame.scroll.y',0)
end
function onTimerCompleted(n) if n=='some' then setProperty('dad.alpha',.001) end end
function onPause() if video then runHaxeCode('var v=getVar("rpv"); if(v!=null) v.pause();') end end
function onResume() if video then runHaxeCode('var v=getVar("rpv"); if(v!=null) v.resume();') end end
function onGameOver() tiraVideo(); mareLiga(false) end
function onEndSong()
  if not botPlay and not pagou and not getProperty('practiceMode') then pagou=true
    local a=rating or 0; local g=(a>=.95 and 120) or (a>=.90 and 85) or (a>=.80 and 55) or 25; g=math.floor(g*(difficultyName=='Easy' and .5 or (difficultyName=='Hard' and 1.5 or 1))); if misses==0 and hits>20 then g=g+30; unlockAchievement('sub_admin') end
    setDataFromSave('substitute','rbx',(tonumber(getDataFromSave('substitute','rbx',0)) or 0)+g); setDataFromSave('substitute','replay',true); flushSaveData('substitute')
    if not foi then runHaxeCode("import backend.Highscore; import backend.Song; Highscore.saveScore(Song.loadedSongName, game.songScore, PlayState.storyDifficulty, game.ratingPercent);") end end
  if not foi then foi=true; loadSong('Server Lobby',1); return Function_Stop end
end
function onDestroy() setPropertyFromClass('openfl.Lib','application.window.title','SUBSTITUTE') end
