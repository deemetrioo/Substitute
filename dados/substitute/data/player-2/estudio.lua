luaDebugMode=false
-- Player 2: a tela e o estudio onde os dois montam o mapa. cada nota acertada digita um pedaco do codigo.
local PX={{289,293},{343,362},{0,144},{3,240},{141,222},{0,103},{0,61},{70,35},{0,152},{219,44},{297,112},{300,2},{346,112},{0,40},{388,75},{248,172},{299,65},{195,0},{299,0},{128,88},{58,89},{0,150},{0,206},{0,155},{0,221},{332,146},{470,173},{592,218}}
local SX={{290,294,434,390},{343,320,464,415},{0,99,227,275},{0,185,263,340},{144,175,333,320},{0,43,213,238},{0,0,248,215},{22,0,285,204},{0,0,149,250},{199,0,335,196},{283,63,570,251},{369,320,464,404},{284,95,550,249},{278,0,558,182},{307,8,657,220},{255,125,416,245},{216,11,337,189},{241,0,402,130},{220,0,371,82},{259,116,404,312},{345,115,491,304},{24,262,299,387},{86,195,324,344},{0,248,436,360},{360,202,590,344},{359,103,611,287},{363,111,611,293},{582,106,674,232}}
local MCX,MCY,ZF=1052.16,515.42,2.7126
local L='en'
local LN={ -- {compasso, quem, chave}
{4.5,1,'a1'},{8.5,2,'a2'},{12,1,'a3'},{15.2,2,'a4'},{16.4,1,'a5'},{20.5,2,'a6'},{26,1,'a7'},{33.5,2,'a8'},{34.7,1,'a9'},{36.1,1,'ab'},{37,0,'b0'},{39,2,'b1'},{43,2,'b2'},{45.6,0,'b3'},{47.6,1,'a7'},{49.3,2,'b4'},{52,1,'c1'},{53,1,'c2'},{55.4,1,'c3'},{56.8,2,'c4'},{58.3,3,'c5'},{59.6,3,'c5'},{60.2,1,'c6'},{61,2,'c7'}}
local T={
en={ab="brb",a1='you type, i build',a2='is it Path or path',a3='capital P',a4='the house fell over lol',a5='anchored = true',a6='it works!!',a7='made this map for us',a8='why 4 players? its just us',a9="so it won't look lonely",b0='player1 has disconnected.',b1='hello?',b2='i kept every recording',b3='playing recording_014',b4='hi',c1='made this map',c2='made this made this',c3="don't turn me off",c4='you never said that',c5='him:Stop()  -  access denied',c6='i am right here',c7="you're not him",fim='1/4 players online',cr='map.lua stopped working',cr2='reopening...',ro='RECORDING',on='LIVE',st='Connection',mi='Misses',ac='Accuracy'},
pt={ab="já volto",a1='você digita, eu construo',a2='é Path ou path',a3='P maiúsculo',a4='a casa caiu kkkk',a5='anchored = true',a6='funcionou!!',a7='fiz esse mapa pra gente',a8='por que 4 jogadores? somos só nós',a9='pra não parecer solitário',b0='player1 desconectou.',b1='oi?',b2='eu guardei todas as gravações',b3='tocando recording_014',b4='oi',c1='fiz esse mapa',c2='fiz esse fiz esse',c3='não me desliga',c4='você nunca disse isso',c5='him:Stop()  -  acesso negado',c6='eu estou bem aqui',c7='você não é ele',fim='1/4 jogadores online',cr='map.lua parou de funcionar',cr2='reabrindo...',ro='GRAVAÇÃO',on='AO VIVO',st='Conexão',mi='Erros',ac='Precisão'},
es={ab="ya vuelvo",a1='tú escribes, yo construyo',a2='es Path o path',a3='P mayúscula',a4='la casa se cayó jaja',a5='anchored = true',a6='¡¡funciona!!',a7='hice este mapa para nosotros',a8='¿por qué 4 jugadores? somos dos',a9='para que no parezca solitario',b0='player1 se desconectó.',b1='¿hola?',b2='guardé todas las grabaciones',b3='reproduciendo recording_014',b4='hola',c1='hice este mapa',c2='hice este hice este',c3='no me apagues',c4='nunca dijiste eso',c5='him:Stop()  -  acceso denegado',c6='estoy aquí mismo',c7='tú no eres él',fim='1/4 jugadores en línea',cr='map.lua dejó de funcionar',cr2='reabriendo...',ro='GRABACIÓN',on='EN VIVO',st='Conexión',mi='Fallos',ac='Precisión'},
fr={ab="je reviens",a1='tu écris, je construis',a2="c'est Path ou path",a3='P majuscule',a4='la maison est tombée mdr',a5='anchored = true',a6='ça marche !!',a7='fait cette carte pour nous',a8='pourquoi 4 joueurs ? on est deux',a9="pour qu'elle n'ait pas l'air seule",b0='player1 est déconnecté.',b1='allô ?',b2="j'ai gardé tous les enregistrements",b3='lecture de recording_014',b4='salut',c1='fait cette carte',c2='fait cette fait cette',c3="ne m'éteins pas",c4="tu n'as jamais dit ça",c5='him:Stop()  -  accès refusé',c6='je suis juste là',c7="tu n'es pas lui",fim='1/4 joueurs en ligne',cr='map.lua a cessé de fonctionner',cr2='réouverture...',ro='ENREGISTRÉ',on='EN DIRECT',st='Connexion',mi='Ratés',ac='Précision'},
de={ab="bin gleich da",a1='du tippst, ich baue',a2='heißt es Path oder path',a3='großes P',a4='das Haus ist umgefallen lol',a5='anchored = true',a6='es klappt!!',a7='die Karte ist für uns',a8='warum 4 Spieler? wir sind zwei',a9='damit sie nicht einsam wirkt',b0='player1 hat die Verbindung getrennt.',b1='hallo?',b2='ich habe jede Aufnahme behalten',b3='spielt recording_014',b4='hi',c1='die Karte ist',c2='die Karte die Karte',c3='schalt mich nicht ab',c4='das hast du nie gesagt',c5='him:Stop()  -  Zugriff verweigert',c6='ich bin doch hier',c7='du bist nicht er',fim='1/4 Spieler online',cr='map.lua reagiert nicht mehr',cr2='wird neu geöffnet...',ro='AUFNAHME',on='LIVE',st='Verbindung',mi='Fehler',ac='Genauigkeit'},
it={ab="torno subito",a1='tu scrivi, io costruisco',a2='è Path o path',a3='P maiuscola',a4='la casa è caduta ahah',a5='anchored = true',a6='funziona!!',a7='ho fatto questa mappa per noi',a8='perché 4 giocatori? siamo in due',a9='così non sembra sola',b0='player1 si è disconnesso.',b1='ehi?',b2='ho tenuto ogni registrazione',b3='riproduzione di recording_014',b4='ciao',c1='ho fatto questa mappa',c2='ho fatto ho fatto',c3='non spegnermi',c4="non l'hai mai detto",c5='him:Stop()  -  accesso negato',c6='sono proprio qui',c7='tu non sei lui',fim='1/4 giocatori online',cr='map.lua ha smesso di funzionare',cr2='riapertura...',ro='REGISTRATO',on='LIVE',st='Connessione',mi='Errori',ac='Precisione'},
ru={ab="я сейчас",a1='ты пишешь, я строю',a2='Path или path',a3='P большая',a4='дом упал лол',a5='anchored = true',a6='работает!!',a7='сделал эту карту для нас',a8='почему 4 игрока? нас двое',a9='чтобы не выглядело одиноко',b0='player1 отключился.',b1='алло?',b2='я сохранила все записи',b3='играет recording_014',b4='привет',c1='сделал эту карту',c2='сделал эту сделал эту',c3='не выключай меня',c4='ты этого не говорил',c5='him:Stop()  -  доступ запрещён',c6='я прямо здесь',c7='ты не он',fim='1/4 игроков онлайн',cr='map.lua не отвечает',cr2='перезапуск...',ro='ЗАПИСЬ',on='ЭФИР',st='Связь',mi='Промахи',ac='Точность'}}
local function t(k) return (T[L] or T.en)[k] or T.en[k] or k end
local COD={ -- {comeca, termina, linhas}
{0,37,{'-- our map','local map = Map.new("us")','map:Path("sand")','map:Spawn(0, 0)','local home = map:House("yellow")','home:Roof("red")','map:Tree(2)','local h2 = map:House("white")','h2.Anchored = true','h2:Roof("blue")','map:Obby(16)','map:Lamps(2)','map:Blocks(3)','map:Fence(12)','local sign = map:Sign()','sign.Text = "4 PLAYERS"'}},
{37,46.5,{'-- he is not here','local all = Recordings:GetAll()','local him = Rig.new("player1")','for _, clip in all do','    him:Learn(clip)','end','him.Arm = map:Find("arm")','him:Play("recording_014")'}},
{46.5,56,{'him:Answer()','him:Answer()'}},
{56,64,{'him:Stop()','him:Stop()','him:Stop()','him:Stop()','him:Destroy()'}}}
local EXP={{1,'Path'},{2,'SpawnLocation'},{3,'House1'},{6,'  Roof'},{9,'Tree1'},{10,'Tree2'},{11,'House2'},{14,'  Roof'},{15,'Tree3'},{16,'Obby'},{20,'Lamp1'},{21,'Lamp2'},{22,'Blocks'},{24,'Fence'},{25,'Sign'},{27,'  Text'}}
local bar=0
local passo_=0
local cam1='live'
local crash=false
local fim=false
local pagou,foi=false,false
local cs=1        -- secao do codigo
local cN={0,0,0,0}
local cH=0
local curx,cury=640,260
local falas=0
local EK=.804
local function tex(tag,s,x,y,sz,w,al,cor,cam) makeLuaText(tag,s,w or 0,x,y); setTextFont(tag,'roblox.ttf'); setTextSize(tag,sz); setTextAlignment(tag,al or 'left'); setTextColor(tag,cor or 'FFFFFF'); setTextBorder(tag,0,'000000'); setObjectCamera(tag,cam or 'game'); setScrollFactor(tag,0,0); setProperty(tag..'.antialiasing',true); addLuaText(tag,true) end
local function img(tag,f,x,y,k,frente) makeLuaSprite(tag,'subst/'..f,x,y); if k then scaleObject(tag,k,k) end; setScrollFactor(tag,0,0); addLuaSprite(tag,frente or false) end
local function vis(tag,b) setProperty(tag..'.visible',b) end
function onCreate()
  local op=getModSetting('language'); L=({['Português']='pt',['Español']='es',['Français']='fr',['Deutsch']='de',['Italiano']='it',['Русский']='ru'})[op] or 'en'
  setPropertyFromClass('openfl.Lib','application.window.title','SUBSTITUTE - Player 2'); setPropertyFromClass('flixel.FlxG','mouse.visible',false)
  img('ui','p2_ui',0,0); img('v0','p2_base',312,52,EK)
  makeAnimatedLuaSprite('pcs','subst/p2_pecas',-3000,0); addLuaSprite('pcs',false)
  for i=1,28 do local g='pc'..i; makeAnimatedLuaSprite(g,'subst/p2_pecas',0,0); addAnimationByPrefix(g,'a',string.format('p%02d_',i),1,false); playAnim(g,'a',true); scaleObject(g,EK,EK); setScrollFactor(g,0,0); vis(g,false); addLuaSprite(g,false) end
  for _,k in ipairs({'dupla','so','volta','nota'}) do img('v_'..k,'p2_'..k,312,52,EK); vis('v_'..k,false) end
  makeAnimatedLuaSprite('sel','subst/p2_sel',0,0); for i=1,28 do addAnimationByPrefix('sel','s'..i,string.format('s%02d_',i),1,false) end; scaleObject('sel',EK,EK); setScrollFactor('sel',0,0); vis('sel',false); addLuaSprite('sel',false)
  img('cur','cursor',640,260,.55); vis('cur',false)
  addCharacterToList('namorado-cam','dad')
end
local function code(n) return COD[n][3] end
local function mostraCod(pos) -- pos = quantas letras da secao ja foram digitadas
  local P=code(cs); local y,r=288,pos; local ini=math.max(1,1)
  for i=1,16 do local g='cd'..i; local l=P[i]; if l and r>0 then local s=l:sub(1,r); r=r-#l; local ult=r<=0; setTextString(g,string.format('%2d ',i)..s..(ult and '|' or '')); setTextColor(g,l:sub(1,2)=='--' and '6FAF6A' or (l:find('Stop') or l:find('Destroy')) and 'FF6A5A' or l:find('him') and 'C99BFF' or 'D8DCE6') else setTextString(g,'') end end
end
local function diz(q,s)
  falas=falas+1; for i=1,6 do local a,b='ot'..i,'ot'..(i+1); setTextString(a,getTextString(b)); setProperty(a..'.color',getProperty(b..'.color')) end
  setTextString('ot7',(q==1 and '[player1]  ' or q==2 and '[player2]  ' or q==3 and '[error]  ' or '[system]  ')..s); setTextColor('ot7',q==1 and '7FB8FF' or q==2 and 'FF8FCB' or q==3 and 'FF5A4A' or 'A0A6B8'); if q~=2 or bar>37 then playSound('subst_msg',q==3 and .5 or .32) end
end
function onCreatePost()
  for _,p in ipairs({'healthBar','iconP1','iconP2','scoreTxt','timeBar','timeTxt'}) do vis(p,false) end; vis('gf',false)
  setProperty('camZoomingMult',0); setProperty('isCameraOnForcedPos',true); setProperty('showRating',false); setProperty('showComboNum',false); setProperty('showCombo',false); setProperty('skipCountdown',true)
  runHaxeCode("game.boyfriend.scrollFactor.set(0,0); game.dad.scrollFactor.set(0,0); game.camGame.scroll.set(0,0);")
  img('sem','p2_sem',12,52,nil,true); vis('sem',false)
  for i=1,2 do local x=i==1 and 12 or 980; makeLuaSprite('pl'..i,nil,x,224); makeGraphic('pl'..i,288,20,'000000'); setProperty('pl'..i..'.alpha',.55); setScrollFactor('pl'..i,0,0); addLuaSprite('pl'..i,true); tex('pn'..i,'player'..i,x+26,227,13); tex('pe'..i,t('on'),x+150,227,12,130,'right','7CF07C'); makeLuaSprite('mc'..i,nil,x+8,230); makeGraphic('mc'..i,10,8,'7CF07C'); setScrollFactor('mc'..i,0,0); addLuaSprite('mc'..i,true) end
  if not lowQuality then makeAnimatedLuaSprite('fita','subst/chiado',12,52); addAnimationByPrefix('fita','a','chia',24,true); setGraphicSize('fita',288,192); setBlendMode('fita','add'); setProperty('fita.alpha',.10); setScrollFactor('fita',0,0); addLuaSprite('fita',true); vis('fita',false) end
  for i=1,16 do tex('cd'..i,'',984,270+i*16,13,300) end; setTextColor('cd1','D8DCE6')
  makeLuaSprite('exf',nil,976,546); makeGraphic('exf',296,142,'16171B'); setScrollFactor('exf',0,0); addLuaSprite('exf',true); tex('ex0','Explorer',988,551,12,0,'left','828896'); for i=1,7 do tex('ex'..i,'',992,554+i*17,13,270,'left','C8CCD8') end; setTextString('ex1','v Workspace')
  for i=1,7 do tex('ot'..i,'',322,482+i*24,17,640) end
  tex('stt','',14,699,14,1252,'left','B8BECC'); tex('rat','',412,218,22,448,'center'); setTextBorder('rat',2,'000000'); setTextFont('rat','bungee.ttf')
  -- a visao de tras: comeca olhando ele no PC e entra no monitor
  img('abre','p2_abre',0,0,.6667,true); img('cost','p2_costas',0,0,.6667,true); vis('cost',false)
  makeLuaSprite('pr',nil,-40,-40); makeGraphic('pr',1360,800,'000000'); setScrollFactor('pr',0,0); addLuaSprite('pr',true); setProperty('camHUD.alpha',0)
  tex('fm','',0,330,40,1280,'center','C8CCD8'); vis('fm',false)
  -- quantas notas cada trecho do codigo tem
  for i=0,getProperty('unspawnNotes.length')-1 do local ms=getPropertyFromGroup('unspawnNotes',i,'strumTime'); local mp=getPropertyFromGroup('unspawnNotes',i,'mustPress'); local su=getPropertyFromGroup('unspawnNotes',i,'isSustainNote')
    if mp and not su then local b=ms/(stepCrochet*16); for k,c in ipairs(COD) do if b>=c[1] and b<c[2] then cN[k]=cN[k]+1 end end end end
  initSaveData('substitute'); local sk=getDataFromSave('substitute','usa_ouro',false)==true and 'ouro' or (getDataFromSave('substitute','usa_vidro',false)==true and 'mente' or nil)
  if sk then for i=0,7 do setPropertyFromGroup('strumLineNotes',i,'texture','noteSkins/'..sk) end; for i=0,getProperty('unspawnNotes.length')-1 do setPropertyFromGroup('unspawnNotes',i,'texture','noteSkins/'..sk) end end
  runHaxeCode([[ for(n in game.unspawnNotes) if(!n.mustPress){ if(n.isSustainNote){ n.scale.x*=.62; n.scale.y*=1; n.updateHitbox(); n.offsetX=35-n.width/2; } else { n.scale.set(n.scale.x*.62,n.scale.y*.62); n.updateHitbox(); } } ]])
  mostraCod(0)
end
local function setas()
  for i=0,3 do setPropertyFromGroup('playerStrums',i,'x',416+i*112); setPropertyFromGroup('playerStrums',i,'y',downscroll and 566 or 62) end
  runHaxeCode("for(i in 0...4){ var s=game.opponentStrums.members[i]; s.scale.set(.7*.62,.7*.62); s.updateHitbox(); s.x=16+i*70; s.y=dn?600:284; s.alpha=.9; }",{dn=downscroll})
end
function onSongStart() setas(); doTweenAlpha('pr1','pr',0,.9) end
function onCountdownStarted() setas() end
local MX,MY=0,0
local function peca(i)
  passo_=i; local S=SX[i]; local g='pc'..i; if i>1 and luaSpriteExists('pc'..(i-1)) then cancelTween('py'..(i-1)); setProperty('pc'..(i-1)..'.y',52+PX[i-1][2]*EK) end
  vis(g,true); setProperty(g..'.x',312+PX[i][1]*EK); setProperty(g..'.y',52+PX[i][2]*EK-26); doTweenY('py'..i,g,52+PX[i][2]*EK,.30,'bounceOut'); setProperty(g..'.alpha',.35); doTweenAlpha('pa'..i,g,1,.14)
  playAnim('sel','s'..i,true); setProperty('sel.x',312+S[1]*EK); setProperty('sel.y',52+S[2]*EK); vis('sel',true); setProperty('sel.alpha',1); runTimer('sels',1.25)
  curx,cury=312+S[3]*EK,52+S[4]*EK; vis('cur',true); playSound('subst_bloco',.28)
  local l={}; for _,e in ipairs(EXP) do if i>=e[1] then l[#l+1]=e[2] end end; local a=math.max(0,#l-6); for k=1,6 do setTextString('ex'..(k+1),l[a+k] and ('    '..l[a+k]) or ''); setTextColor('ex'..(k+1),a+k==#l and '58B0FF' or 'C8CCD8') end
end
local function vista(k) for _,q in ipairs({'dupla','so','volta','nota'}) do vis('v_'..q,q==k) end; vis('sel',false); vis('cur',false) end
local function pisca(c,d) cameraFlash('game',c,d) end
local EV={ -- roteiro por compasso
{34,function() for i=1,28 do vis('pc'..i,true) end; vista('dupla'); pisca('50FFFFFF',.35) end},
{37,function() cam1='off'; vis('dad',false); vis('sem',true); setTextString('pe1','OFFLINE'); setTextColor('pe1','828896'); vista('so'); setProperty('v_so.alpha',1); cs=2; cH=0; mostraCod(0) end},
{46,function() cam1='rec'; vis('dad',true); vis('sem',false); vis('fita',true); setProperty('dad.color',getColorFromHex('A9B6CE')); setTextString('pe1',t('ro')); setTextColor('pe1','FF5A4A'); vista('volta'); pisca('30FFFFFF',.5) end},
{46.5,function() cs=3; cH=0; mostraCod(0) end},
{54,function() playAnim('dad','novo',true); setProperty('dad.specialAnim',true); if not lowQuality then setProperty('fita.alpha',.22) end; doTweenColor('uic','ui','8C8494',2.5,'linear') end},
{55.2,function() vista('nota') end},
{56,function() cs=4; cH=0; mostraCod(0) end},
{58,function() setProperty('dad.specialAnim',false); setTextString('pe1','???'); setProperty('dad.color',getColorFromHex('FF9A90')); doTweenColor('uic','ui','FF7A6A',.4,'linear'); doTweenColor('vnc','v_nota','FF8A7A',.4,'linear'); cameraShake('game',.004,.5) end},
{62,function() fim=true; setProperty('camHUD.alpha',0); vis('cost',true); setProperty('cost.alpha',1); pisca('FF000000',.25); scaleObject('cost',.6667,.6667); startTween(nil,'cost.scale',{x=.70,y=.70},3.4,{ease='linear'}); vis('fm',true); setProperty('fm.y',640); setTextSize('fm',26); setTextString('fm',t('fim')) end},
{63.1,function() setProperty('pr.alpha',0); doTweenAlpha('pr2','pr',1,.7) end}}
local ei=1
local entrou=false
function onUpdatePost(e)
  if inGameOver then return end
  runHaxeCode("game.camGame.scroll.set(0,0); game.camGame.zoom=1; game.camHUD.zoom=1;")
  bar=getSongPosition()/(stepCrochet*16)
  -- entrada no monitor (compasso 1.6 ao 4)
  if not entrou then local u=math.max(0,math.min(1,(bar-1.4)/2.4)); local v=u*u*u; local k=.6667*(1+v*(ZF-1)); scaleObject('abre',k,k,false); runHaxeCode("var s=game.modchartSprites!=null?null:null;"); setProperty('abre.origin.x',MCX); setProperty('abre.origin.y',MCY); setProperty('abre.offset.x',0); setProperty('abre.offset.y',0); local cx=640+(MCX*.6667-640)*(1-v); local cy=360+(MCY*.6667-360)*(1-v); setProperty('abre.x',cx-MCX); setProperty('abre.y',cy-MCY); setProperty('abre.alpha',1-math.max(0,(u-.82)/.18)); setProperty('camHUD.alpha',math.max(0,(u-.8)/.2)); if u>=1 then entrou=true; vis('abre',false); setProperty('camHUD.alpha',1) end end
  while LN[falas_+1] and bar>=LN[falas_+1][1] do falas_=falas_+1; local l=LN[falas_]; diz(l[2],t(l[3])) end
  local al=math.min(28,math.floor((bar-4)/1.04)+1); if bar>=4 and bar<34 and al>passo_ then if al>passo_+1 then for i=passo_+1,al-1 do setProperty('pc'..i..'.x',312+PX[i][1]*EK); setProperty('pc'..i..'.y',52+PX[i][2]*EK); vis('pc'..i,true) end end; peca(al) end
  while EV[ei] and bar>=EV[ei][1] do EV[ei][2](); ei=ei+1 end
  MX=MX+(curx-MX)*math.min(1,e*9); MY=MY+(cury-MY)*math.min(1,e*9); setProperty('cur.x',MX+math.sin(bar*5)*3); setProperty('cur.y',MY+math.cos(bar*4)*3)
  for i,c in ipairs({'dad','boyfriend'}) do local an=getProperty(c..'.animation.curAnim.name') or ''; local v=(an:sub(1,4)=='sing' and vis_(c)) and (1+math.random()*.8) or .5; scaleObject('mc'..i,1,v,false) end
  if cam1=='rec' and bar>=52 and bar<54 and math.random()<e*7 then setProperty('dad.x',12+math.random(-7,7)) elseif cam1=='rec' then setProperty('dad.x',12) end
  if bar>=58 and not fim then setProperty('v_nota.x',312+math.random(-2,2)) end
  setTextString('stt',t('st')..'  '..math.floor(getHealth()*50)..'%        '..t('mi')..'  '..misses..'        '..t('ac')..'  '..(hits>0 and string.format('%.1f%%',rating*100) or '--')..'        '..score)
  setTextColor('stt',getHealth()<.5 and 'FF6A5A' or 'B8BECC')
  if downscroll then runHaxeCode("for(n in game.notes) if(!n.mustPress) n.visible=n.y>250;") end
end
falas_=0
function vis_(c) return getProperty(c..'.visible') end
function goodNoteHit(id,d,ty,su)
  if su then return end
  local N=math.max(1,cN[cs]); local tot=0; for _,l in ipairs(code(cs)) do tot=tot+#l end
  cH=cH+1; mostraCod(math.min(tot,math.ceil(cH/N*tot)))
  local r=getPropertyFromGroup('notes',id,'rating'); if r and r~='' then setTextString('rat',r:upper()..(combo>4 and '  '..combo or '')); setTextColor('rat',r=='sick' and '7CD8FF' or r=='good' and '8CF08C' or 'FFB35A'); setProperty('rat.alpha',1); cancelTween('ratf'); doTweenAlpha('ratf','rat',0,.5,'quadIn') end
end
function noteMiss(id,d,ty,su) if not su then cH=cH+1; setTextString('rat','SYNTAX ERROR'); setTextColor('rat','FF5A4A'); setProperty('rat.alpha',1); cancelTween('ratf'); doTweenAlpha('ratf','rat',0,.7,'quadIn') end end
function onTimerCompleted(n)
  if n=='sels' then doTweenAlpha('sela','sel',0,.25) end
  if n=='reab' then restartSong(true) end
end
function onGameOver()
  if crash then return Function_Stop end
  crash=true; runHaxeCode("FlxG.sound.music.volume=0; game.vocals.volume=0; game.opponentVocals.volume=0; game.boyfriend.stunned=true; for(n in game.notes) n.visible=false;")
  makeLuaSprite('cr0',nil,0,0); makeGraphic('cr0',1280,720,'FFFFFF'); setObjectCamera('cr0','other'); setProperty('cr0.alpha',.35); addLuaSprite('cr0',true); img('cr1','janela',360,235,1,true); setObjectCamera('cr1','other'); tex('cr2',t('cr'),470,305,24,430,'left','101010','other'); tex('cr3',t('cr2'),470,350,18,430,'left','404040','other'); playSound('subst_cai',.9); runTimer('reab',1.9); return Function_Stop
end
function onEndSong()
  if not botPlay and not pagou and not getProperty('practiceMode') then pagou=true
    local a=rating or 0; local g=(a>=.95 and 100) or (a>=.90 and 70) or (a>=.80 and 45) or 20; g=math.floor(g*(difficultyName=='Easy' and .5 or (difficultyName=='Hard' and 1.5 or 1))); if misses==0 and hits>20 then g=g+30; unlockAchievement('sub_admin') end
    setDataFromSave('substitute','rbx',(tonumber(getDataFromSave('substitute','rbx',0)) or 0)+g); flushSaveData('substitute')
    if not foi then runHaxeCode("import backend.Highscore; import backend.Song; Highscore.saveScore(Song.loadedSongName, game.songScore, PlayState.storyDifficulty, game.ratingPercent);") end end
  if not foi then foi=true; loadSong('Server Lobby',1); return Function_Stop end
end
function onDestroy() setPropertyFromClass('openfl.Lib','application.window.title','SUBSTITUTE') end
