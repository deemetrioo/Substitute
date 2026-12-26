luaDebugMode=false
-- Good Game: filme antigo no cemiterio que o Estevao construiu. a lembranca e a Normal Match; ela volta inteira e depois queima.
local L='en'
local T={
en={by="a map by Estefv666",r1="sorry. i said brb.",r2="i really was coming back.",e1="i kept your house.",s1="we heard you calling us.",s2="you can stop looking now.",e2="i don't want to stop.",ty="KCMGCM is typing...",k1="i stayed so you could go.",k2="so go.",no="D O N ' T   G O",e3="that wasn't one of you.",t1="one last round?",sa="%s has left the game.",sc="Score",mi="Misses",ac="Accuracy"},
pt={by="um mapa de Estefv666",r1="desculpa. eu falei que já voltava.",r2="eu ia voltar de verdade.",e1="eu guardei a tua casa.",s1="a gente te ouviu chamando.",s2="já pode parar de procurar.",e2="eu não quero parar.",ty="KCMGCM está digitando...",k1="eu fiquei pra você poder ir.",k2="então vai.",no="N Ã O   V A I",e3="isso não foi nenhum de vocês.",t1="uma última partida?",sa="%s saiu do jogo.",sc="Pontos",mi="Erros",ac="Precisão"},
es={by="un mapa de Estefv666",r1="perdón. dije que ya volvía.",r2="de verdad iba a volver.",e1="guardé tu casa.",s1="te oímos llamarnos.",s2="ya puedes dejar de buscar.",e2="no quiero parar.",ty="KCMGCM está escribiendo...",k1="me quedé para que tú pudieras irte.",k2="así que vete.",no="N O   T E   V A Y A S",e3="ese no era ninguno de ustedes.",t1="¿una última partida?",sa="%s salió del juego.",sc="Puntos",mi="Fallos",ac="Precisión"},
fr={by="une carte de Estefv666",r1="désolé. j'avais dit que je revenais.",r2="j'allais vraiment revenir.",e1="j'ai gardé ta maison.",s1="on t'a entendu nous appeler.",s2="tu peux arrêter de chercher.",e2="je ne veux pas arrêter.",ty="KCMGCM est en train d'écrire...",k1="je suis resté pour que tu partes.",k2="alors pars.",no="N E   P A R S   P A S",e3="ce n'était aucun de vous.",t1="une dernière partie ?",sa="%s a quitté la partie.",sc="Score",mi="Ratés",ac="Précision"},
de={by="eine Karte von Estefv666",r1="sorry. ich sagte, bin gleich da.",r2="ich wollte wirklich zurückkommen.",e1="ich hab dein Haus behalten.",s1="wir haben dich rufen gehört.",s2="du kannst aufhören zu suchen.",e2="ich will nicht aufhören.",ty="KCMGCM schreibt...",k1="ich blieb, damit du gehen kannst.",k2="also geh.",no="G E H   N I C H T",e3="das war keiner von euch.",t1="eine letzte Runde?",sa="%s hat das Spiel verlassen.",sc="Punkte",mi="Fehler",ac="Genauigkeit"},
it={by="una mappa di Estefv666",r1="scusa. avevo detto torno subito.",r2="stavo tornando davvero.",e1="ho tenuto la tua casa.",s1="ti abbiamo sentito chiamarci.",s2="puoi smettere di cercare.",e2="non voglio smettere.",ty="KCMGCM sta scrivendo...",k1="sono rimasto perché tu potessi andare.",k2="allora vai.",no="N O N   A N D A R E",e3="quello non era nessuno di voi.",t1="un'ultima partita?",sa="%s ha lasciato il gioco.",sc="Punti",mi="Errori",ac="Precisione"},
ru={by="карта Estefv666",r1="прости. я сказал, что скоро вернусь.",r2="я правда возвращался.",e1="я сохранил твой дом.",s1="мы слышали, как ты нас зовёшь.",s2="можешь больше не искать.",e2="я не хочу останавливаться.",ty="KCMGCM печатает...",k1="я остался, чтобы ты мог уйти.",k2="так иди.",no="Н Е   У Х О Д И",e3="это был не один из вас.",t1="последний раунд?",sa="%s вышел из игры.",sc="Счёт",mi="Промахи",ac="Точность"}}
local function t(k) return (T[L] or T.en)[k] or T.en[k] end
local bar=0
local W=nil                 -- 'costas' ou 'frente'
local G={raf={x=70,y=60},ste={x=460,y=40},kau={x=750,y=30}}
local ORD={'raf','ste','kau'}
local FG={raf={-10,70,1.08},ste={433,-46,1.12},kau={830,40,1.08}} -- lugar deles atras do Estevao
local al={raf=0,ste=0,kau=0}      -- transparencia atual
local quer={raf=0,ste=0,kau=0}
local sobe={raf=0,ste=0,kau=0}
local ult={raf=-9999,ste=-9999,kau=-9999}
local ei,ci=1,1
local fr,frT=0,0
local suj=1        -- quanto o filme esta gasto
local rola=0       -- rolo escapando
local zo,zoA=1,1
local cx,cy=640,360
local ax,ay=640,360
local iris,irisA=2,2
local travado=false
local fim,pagou,foi=false,false,false
local vez=0
acabou=false
local opA=0
local cap,capN,capT='',0,0
local function tex(tag,s,x,y,sz,w,al_,cor,cam) makeLuaText(tag,s,w or 0,x,y); setTextFont(tag,'filme.ttf'); setTextSize(tag,sz); setTextAlignment(tag,al_ or 'center'); setTextColor(tag,cor or 'F0F0F0'); setTextBorder(tag,2.5,'0A0A0A'); setObjectCamera(tag,cam or 'hud'); setProperty(tag..'.antialiasing',true); addLuaText(tag,true) end
local function img(tag,f,x,y,k,frente,fixo) makeLuaSprite(tag,'subst/'..f,x,y); if k then scaleObject(tag,k,k) end; if fixo then setScrollFactor(tag,0,0) end; addLuaSprite(tag,frente or false) end
local function vis(g,b) setProperty(g..'.visible',b) end
function onCreate()
  local op=getModSetting('language'); L=({['Português']='pt',['Español']='es',['Français']='fr',['Deutsch']='de',['Italiano']='it',['Русский']='ru'})[op] or 'en'
  setPropertyFromClass('openfl.Lib','application.window.title','SUBSTITUTE - Good Game'); setPropertyFromClass('flixel.FlxG','mouse.visible',false)
  img('bc','cem_costas',-100,-56,1/1.3); img('bf_','cem_frente',-100,-56,1/1.3)
  img('mem','cem_memoria',-100,-56,1480/960); setProperty('mem.alpha',0)
  img('bicho','cem_bicho',-100,-56); vis('bicho',false)
  for _,k in ipairs(ORD) do makeAnimatedLuaSprite(k,k=='raf' and 'characters/cem_raf' or 'subst/cem_'..k,G[k].x,G[k].y); addAnimationByPrefix(k,'idle','idle_',10,true); for _,d in ipairs({'L','D','U','R'}) do addAnimationByPrefix(k,'c'..d,'c'..d..'_',18,false) end; addAnimationByPrefix(k,'gg','gg_',10,false); playAnim(k,'idle',true); setProperty(k..'.alpha',0); addLuaSprite(k,false) end
end
function onCreatePost()
  for _,p in ipairs({'timeBar','timeTxt','gf','dad','iconP1','iconP2'}) do vis(p,false) end
  setProperty('camZoomingMult',0); setProperty('isCameraOnForcedPos',true); setProperty('skipCountdown',true); setProperty('showRating',false); setProperty('showComboNum',false); setProperty('showCombo',false)
  runHaxeCode("game.healthBar.setColors(0xFF1C1C1C,0xFFE6E6E6);")
  if not lowQuality then for i=1,2 do img('nv'..i,'film_nevoa',(i-2)*1480-100,470,1480/1280,true); setProperty('nv'..i..'.alpha',.75) end end
  makeAnimatedLuaSprite('eco','subst/cem_costas_est',470,400); for _,k in ipairs({'m','l','r'}) do addAnimationByPrefix('eco',k,k..'_',7,true) end; playAnim('eco','m',true); addLuaSprite('eco',true)
  makeLuaSprite('claro',nil,-120,-80); makeGraphic('claro',1520,880,'FFFFFF'); setProperty('claro.alpha',0); addLuaSprite('claro',true)
  makeAnimatedLuaSprite('fogo','subst/film_queima',0,0); addAnimationByPrefix('fogo','a','q',9,false); scaleObject('fogo',2.02,2.02); setScrollFactor('fogo',0,0); setObjectCamera('fogo','other'); vis('fogo',false); addLuaSprite('fogo',true)
  makeLuaSprite('fl',nil,-20,-20); makeGraphic('fl',1320,760,'000000'); setObjectCamera('fl','other'); setProperty('fl.alpha',0); addLuaSprite('fl',true)
  if not lowQuality then makeAnimatedLuaSprite('gr','subst/film_grao',0,0); addAnimationByPrefix('gr','a','g',0,false); playAnim('gr','a',true); scaleObject('gr',2,2); setObjectCamera('gr','other'); addLuaSprite('gr',true)
    makeAnimatedLuaSprite('su','subst/film_sujo',0,0); addAnimationByPrefix('su','a','s',0,false); playAnim('su','a',true); scaleObject('su',2,2); setObjectCamera('su','other'); addLuaSprite('su',true)
    for i=1,3 do makeLuaSprite('ri'..i,nil,200*i,0); makeGraphic('ri'..i,i==2 and 2 or 1,720,'F0F0F0'); setObjectCamera('ri'..i,'other'); setProperty('ri'..i..'.alpha',0); addLuaSprite('ri'..i,true) end end
  makeLuaSprite('marca','subst/film_iris',0,0); vis('marca',false) -- so pra pre-carregar
  img('ir','film_iris',0,0,2,true); setObjectCamera('ir','other')
  img('mold','film_moldura',0,0,nil,true); setObjectCamera('mold','other')
  makeLuaSprite('cue',nil,1168,64); makeGraphic('cue',26,26,'FFFFFF'); setObjectCamera('cue','other'); vis('cue',false); addLuaSprite('cue',true)
  img('lid','film_lider',0,0,2,true); setObjectCamera('lid','other'); tex('num','3',0,250,170,1280,'center','141414','other'); setTextBorder('num',0,'FFFFFF')
  img('car','film_cartela',0,0,2,true); setObjectCamera('car','other'); vis('car',false); tex('c1','',140,270,58,1000,'center','E8E8E8','other'); tex('c2','',140,390,28,1000,'center','B8B8B8','other'); setTextBorder('c1',0,'000000'); setTextBorder('c2',0,'000000')
  tex('cap','',140,downscroll and 172 or 556,30,1000,'center','F4F4F4'); setTextBorder('cap',3,'050505')
  tex('rat','',0,0,24,448,'center'); setTextFont('scoreTxt','filme.ttf'); setTextSize('scoreTxt',16)
  for i=1,3 do tex('sai'..i,'',40,(downscroll and 540 or 40)+i*30,20,700,'left','D8D8D8'); setTextFont('sai'..i,'roblox.ttf') end
  runHaxeCode("for(n in game.unspawnNotes) n.noteSplashData.disabled=true;"); setProperty('camHUD.alpha',0); vista('costas'); updateScore_()
  initSaveData('substitute'); local sk=getDataFromSave('substitute','usa_vidro',false)==true and 'mente' or nil
  if sk then for i=0,7 do setPropertyFromGroup('strumLineNotes',i,'texture','noteSkins/'..sk) end; for i=0,getProperty('unspawnNotes.length')-1 do setPropertyFromGroup('unspawnNotes',i,'texture','noteSkins/'..sk) end end
end
function updateScore_() setTextString('scoreTxt',t('sc')..'  '..score..'      '..t('mi')..'  '..misses..'      '..t('ac')..'  '..(hits>0 and string.format('%.1f%%',rating*100) or '--')) end
function onUpdateScore() updateScore_() end
function vista(v,juntos)
  W=v; local c=v=='costas'; vis('bc',c); vis('bf_',not c); vis('eco',c); vis('boyfriend',not c); JT=juntos
  for _,k in ipairs(ORD) do local g=(not c) and FG[k] or {G[k].x,G[k].y,1}; scaleObject(k,g[3],g[3]); G[k].bx,G[k].by=g[1],g[2] end
  if not c then for _,k in ipairs(ORD) do if not juntos then quer[k]=0; al[k]=0; setProperty(k..'.alpha',0) end end end
  zoA=1; zo=1
end
local function corte(v,j) cap=''; setTextString('cap',''); vista(v,j); setProperty('fl.alpha',.85); pulo=2 end -- emenda do rolo: um quadro escuro e um tranco
local function so(k) for _,q in ipairs(ORD) do quer[q]=(k=='todos' or q==k) and 1 or 0; if quer[q]==1 and al[q]<.05 then sobe[q]=1 end end; playAnim('eco',k=='raf' and 'l' or k=='kau' and 'r' or 'm',true) end
local capV=32
local function fala(s,d,v) cap=s; capN=-1; capT=0; capD=d or 4.2; capV=v or 32 end
local function cartela(a,b) vis('car',a~=nil); vis('c1',a~=nil); vis('c2',a~=nil); if a then setTextString('c1',a); setTextString('c2',b or ''); setProperty('c1.y',b and b~='' and 268 or 306) end end
local function cueDot() vis('cue',true); runTimer('cue',.17) end
local EV={
{0,function() vis('ir',false) end},
{1,function() setTextString('num','2'); setTextString('num','3') end},{1.25,function() setTextString('num','2') end},{1.5,function() setTextString('num','1') end},
{1.75,function() vis('lid',false); vis('num',false); cartela('GOOD GAME',t('by')) end},
{4,function() cartela(); vis('ir',true); iris=2; irisA=38 end},
{5.6,function() doTweenAlpha('hu','camHUD',1,1) end},
{5.9,function() corte('frente') end},
{9.7,cueDot},{9.95,function() corte('costas'); so('raf') end},{10.3,function() fala(t('r1')) end},{12.2,function() fala(t('r2')) end},
{13.95,function() so(''); corte('frente') end},{16,function() fala(t('e1')) end},
{17.7,cueDot},{17.95,function() corte('costas'); so('ste') end},{18.3,function() fala(t('s1')) end},{20.2,function() fala(t('s2')) end},
{21.95,function() so(''); corte('frente') end},{24,function() fala(t('e2')) end},
{25.95,function() corte('costas'); so(''); playAnim('eco','r',true) end},{26.3,function() fala(t('ty'),4.4) end},
{27.8,function() so('kau') end},{28.3,function() fala(t('k1')) end},{30.2,function() fala(t('k2')) end},
{31.95,function() so(''); corte('frente') end},
-- o filme engasga
{36,function() travado=true; suj=2.4 end},{36.5,function() vis('bicho',true); runTimer('bx',.07) end},{36.75,function() rola=1 end},{37,function() vis('bicho',true); runTimer('bx',.13); fala(t('no'),1.2,400) end},
{37.25,function() vis('bicho',true); setProperty('fl.alpha',.6); zo=1.18; zoA=1.18; cameraShake('game',.008,.4) end},{37.5,function() vis('bicho',false); zoA=1; fala(t('e3'),2.2) end},
{37.95,function() travado=false; suj=1.3; corte('costas'); so('todos') end},{38.3,function() fala(t('t1')) end},
{41.95,function() corte('frente',true); for _,k in ipairs(ORD) do quer[k]=.55 end end},{45.6,cueDot},
-- climax: a lembranca volta por cima do cemiterio
{45.95,function() corte('frente',true); for _,k in ipairs(ORD) do quer[k]=1 end; doTweenAlpha('mm','mem',.62,2.4,'sineInOut'); setProperty('claro.alpha',.8); doTweenAlpha('cl','claro',0,1.2); suj=1.7; zoA=1.08 end},
{48,function() rola=1; zoA=1.02 end},{49.95,function() corte('frente',true); zoA=1.12 end},{52,function() zoA=1.03 end},
{53.95,function() corte('costas'); so('raf'); zoA=1.10; ax=560 end},{54.95,function() so('ste'); ax=640 end},{55.95,function() so('kau'); ax=720 end},{56.95,function() ax=640; corte('frente',true); for _,k in ipairs(ORD) do quer[k]=.8 end end},
{57.95,function() corte('frente',true); for _,k in ipairs(ORD) do quer[k]=1 end; doTweenAlpha('mm','mem',.92,3,'sineInOut'); suj=2.6; zoA=1.14 end},{59,function() rola=1 end},{60.95,cueDot},{61,function() rola=1; suj=3.4 end},
{62,function() vis('fogo',true); playAnim('fogo','a',true); setProperty('claro.alpha',.5); doTweenAlpha('cl','claro',0,.8) end},
{63.4,function() setProperty('claro.alpha',1); setObjectCamera('claro','other'); setProperty('mem.alpha',0); vis('fogo',false); doTweenAlpha('hu','camHUD',0,.4); corte('costas'); so(''); setProperty('fl.alpha',0); suj=.5 end},
{65,function() doTweenAlpha('cl','claro',.0,3.2,'sineOut'); doTweenAlpha('hu','camHUD',1,1.6); zoA=1 end},
{65.9,function() so('raf') end},{66.2,function() gg('raf') end},{66.95,function() quer.raf=0; quer.ste=1; sobe.ste=1; playAnim('eco','m',true) end},{67.2,function() gg('ste') end},{67.95,function() quer.ste=0; quer.kau=1; sobe.kau=1; playAnim('eco','r',true) end},{68.2,function() gg('kau') end},
{68.95,function() corte('frente'); zoA=1.10 end},{69.2,function() fala('gg.',3) end},{69.75,function() playAnim('boyfriend','gg',true); setProperty('boyfriend.specialAnim',true) end},
{70.4,function() sai(1,'GhostyRafa') end},{71.2,function() sai(2,'Tetxxs') end},{72,function() sai(3,'KCMGCM') end},
{73.4,function() corte('costas'); so(''); playAnim('eco','m',true); setProperty('boyfriend.specialAnim',false); zoA=1.05; doTweenAlpha('hu','camHUD',0,1) end},
{74,function() irisA=0 end},{74.9,function() acabou=true; vis('ir',false); cartela('THE END') end}}
function sai(i,n) setTextString('sai'..i,string.format(t('sa'),n)); setProperty('sai'..i..'.alpha',0); doTweenAlpha('sa'..i,'sai'..i,1,.3) end
function gg(k) playAnim(k,'gg',true); ult[k]=getSongPosition()+900; fala('gg',1.6) end
function onSongStart() vis('lid',true) end
local SG={[0]='L','D','U','R'}
local QM={Raf={'raf'},Steph={'ste'},Kaua={'kau'},Todos={'raf','ste','kau'}}
function opponentNoteHit(id,d,ty,su) vez=2; for _,k in ipairs(QM[ty] or {}) do if not su and getSongPosition()>ult[k]-100 then playAnim(k,'c'..SG[d],true) end; ult[k]=math.max(ult[k],getSongPosition()) end end
local RN={sick={'ADMIN!','FFFFFF'},good={'PRO','D0D0D0'},bad={'NOOB','A0A0A0'},shit={'OOF','808080'}}
function goodNoteHit(id,d,ty,su) vez=1; if su then return end; local r=RN[getPropertyFromGroup('notes',id,'rating') or '']; if r then setTextString('rat',r[1]..(combo>4 and '  '..combo or '')); setTextColor('rat',r[2]); cancelTween('rf'); setProperty('rat.alpha',1); doTweenAlpha('rf','rat',0,.55,'quadIn') end end
function noteMiss(id,d,ty,su) suj=suj+.0; pulo=1 end
local nx=0
pulo=0
function onUpdatePost(e)
  if inGameOver then return end
  local ms=getSongPosition(); bar=ms/(stepCrochet*16)
  while EV[ei] and bar>=EV[ei][1] do EV[ei][2](); ei=ei+1 end
  -- fantasmas: sobem da lapide, balancam e somem
  for i,k in ipairs(ORD) do local g=G[k]; al[k]=al[k]+(quer[k]-al[k])*math.min(1,e*(quer[k]>al[k] and 2.6 or 3.4)); sobe[k]=sobe[k]*(1-math.min(1,e*2.2)); setProperty(k..'.alpha',al[k]*(.93+.07*math.sin(ms/310+i*2)))
    setProperty(k..'.x',(g.bx or g.x)+math.sin(ms/900+i*1.7)*7); setProperty(k..'.y',(g.by or g.y)+math.sin(ms/640+i)*8+sobe[k]*150)
    if ms-ult[k]>620 and getProperty(k..'.animation.curAnim.name')~='idle' then playAnim(k,'idle',true) end end
  -- legenda batida a maquina
  if cap~='' then capT=capT+e; local n=math.floor(capT*capV); if n~=capN then capN=n; local o,c={},0; for ch in cap:gmatch('[%z\1-\127\194-\244][\128-\191]*') do c=c+1; if c<=n then o[#o+1]=ch end end; setTextString('cap',table.concat(o)) end; if capT>capD then cap=''; setTextString('cap','') end end
  if not lowQuality then nx=nx+e*14; for i=1,2 do setProperty('nv'..i..'.x',(nx%1480)+(i-2)*1480-100); setProperty('nv'..i..'.y',W=='costas' and 440 or 520) end end
  -- setas do outro lado so existem na vez deles
  opA=opA+(((bar>9 and vez==2 or bar>9.4 and bar<10) and 1 or .0)-opA)*math.min(1,e*5); if getPropertyFromClass('backend.ClientPrefs','data.opponentStrums') and not middlescroll then for i=0,3 do setPropertyFromGroup('opponentStrums',i,'alpha',.12+.88*opA) end end
  local sx=getPropertyFromGroup('playerStrums',0,'x') or 732; setProperty('rat.x',sx); setProperty('rat.y',downscroll and 510 or 172)
  -- 14 quadros por segundo: tremor, luz da lampada, riscos
  frT=frT+e; if frT>=1/14 then frT=0; fr=fr+1; local k=suj
    local jx,jy=(math.random()-.5)*1.7*k,(math.random()-.5)*2.4*k; if travado then jy=jy+((fr%3==0) and 26 or 0) end; if pulo>0 then pulo=pulo-1; jy=jy+18 end
    if rola>0 then rola=rola+1; local s=({[2]=-150,[3]=-430,[4]=-690,[5]=420,[6]=160,[7]=40})[rola]; if s then jy=jy+s else rola=0 end end
    setProperty('camGame.x',jx); setProperty('camGame.y',jy); setProperty('camHUD.x',jx*.35); setProperty('camHUD.y',(math.abs(jy)<20 and jy or 0)*.35)
    setProperty('fl.alpha',math.random()*.055*k+(math.random()<.05*k and .10 or 0))
    if not lowQuality then setProperty('gr.animation.curAnim.curFrame',math.random(0,3)); setProperty('gr.flipX',math.random()<.5); setProperty('su.animation.curAnim.curFrame',math.random(0,8)); setProperty('su.flipX',math.random()<.5); setProperty('su.flipY',math.random()<.5); setProperty('su.alpha',math.min(1,.45+.2*k))
      for i=1,3 do local g='ri'..i; if math.random()<.10*k then setProperty(g..'.x',math.random(30,1250)); setProperty(g..'.alpha',.10+math.random()*.16*math.min(k,2.2)) elseif math.random()<.2 then setProperty(g..'.alpha',0) else setProperty(g..'.x',getProperty(g..'.x')+math.random(-2,2)) end end end end
  -- vida baixa: a iris do filme vai fechando
  local alvo=irisA; if irisA>30 and not fim then alvo=getHealth()<1 and 14+24*math.max(0,getHealth()) or 38 end; iris=iris+(alvo-iris)*math.min(1,e*(irisA==0 and 1.5 or 1.6)); local k=math.max(iris,.02); if k<2 and not acabou and not fim then vis('car',true) end; scaleObject('ir',math.max(k,2),math.max(k,2)); setProperty('ir.x',640-370*math.max(k,2)); setProperty('ir.y',(W=='costas' and 350 or 330)-370*math.max(k,2)); vis('ir',iris<37.5 and getProperty('car.visible')==false)
  zo=zo+(zoA-zo)*math.min(1,e*.7); cx=cx+(ax-cx)*math.min(1,e*3); local b=(bar>=46 and bar<62) and math.max(0,1-(bar*4%1)*3)*.012 or 0; setProperty('camGame.zoom',zo+b); setProperty('camGame.scroll.x',cx-640); setProperty('camGame.scroll.y',cy-360)
end
function onTimerCompleted(n) if n=='cue' then vis('cue',false) elseif n=='bx' then vis('bicho',false) elseif n=='reab' then restartSong(true) end end
function onGameOver()
  if fim then return Function_Stop end
  fim=true; runHaxeCode("FlxG.sound.music.volume=0; game.vocals.volume=0; game.opponentVocals.volume=0; game.boyfriend.stunned=true; for(n in game.notes) n.visible=false;"); irisA=0; doTweenAlpha('hu','camHUD',0,.3); playSound('subst_trinca',.7); runTimer('reab',2.4); return Function_Stop
end
function onEndSong()
  if not botPlay and not pagou and not getProperty('practiceMode') then pagou=true
    local a=rating or 0; local g=(a>=.95 and 120) or (a>=.90 and 85) or (a>=.80 and 55) or 25; g=math.floor(g*(difficultyName=='Easy' and .5 or (difficultyName=='Hard' and 1.5 or 1))); if misses==0 and hits>20 then g=g+30; unlockAchievement('sub_admin') end
    setDataFromSave('substitute','rbx',(tonumber(getDataFromSave('substitute','rbx',0)) or 0)+g); setDataFromSave('substitute','gg',true); flushSaveData('substitute')
    if not foi then runHaxeCode("import backend.Highscore; import backend.Song; Highscore.saveScore(Song.loadedSongName, game.songScore, PlayState.storyDifficulty, game.ratingPercent);") end end
  if not foi then foi=true; loadSong('Server Lobby',1); return Function_Stop end
end
function onDestroy() setPropertyFromClass('openfl.Lib','application.window.title','SUBSTITUTE') end
