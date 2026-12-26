luaDebugMode=false
-- RESTART: antes de todo mundo. o ultimo dos quatro escondido atras do muro, e o bicho do outro lado.
local L='en'
local T={
en={['left']="left the game",['join']="joined the game",['on']="players online",['l1']="vascao?",['l2']="where are you?",['l3']="come out. it's just us.",['l4']="that's not them.",['l5']="there is only one left.",['l6']="...is it gone?",['e1']="The server is empty.",['e2']="Restarting...",['sc']="Score",['mi']="Misses",['ac']="Accuracy",['dica']="To chat click here or press \"/\" key",['dano']="red bricks hurt. don't touch them."},
pt={['left']="saiu do jogo",['join']="entrou no jogo",['on']="jogadores online",['l1']="vascao?",['l2']="cadê você?",['l3']="pode sair. é só a gente.",['l4']="não são eles.",['l5']="só falta um.",['l6']="...ele foi embora?",['e1']="O servidor está vazio.",['e2']="Reiniciando...",['sc']="Pontos",['mi']="Erros",['ac']="Precisão",['dica']="Para conversar, clique aqui ou aperte \"/\"",['dano']="os blocos vermelhos machucam. não encosta."},
es={['left']="salió del juego",['join']="entró al juego",['on']="jugadores en línea",['l1']="¿vascao?",['l2']="¿dónde estás?",['l3']="sal. solo somos nosotros.",['l4']="no son ellos.",['l5']="solo queda uno.",['l6']="...¿se fue?",['e1']="El servidor está vacío.",['e2']="Reiniciando...",['sc']="Puntos",['mi']="Fallos",['ac']="Precisión",['dica']="Para chatear, haz clic aquí o pulsa \"/\"",['dano']="los bloques rojos hacen daño. no los toques."},
fr={['left']="a quitté la partie",['join']="a rejoint la partie",['on']="joueurs en ligne",['l1']="vascao ?",['l2']="où es-tu ?",['l3']="sors. c'est juste nous.",['l4']="ce n'est pas eux.",['l5']="il n'en reste qu'un.",['l6']="...il est parti ?",['e1']="Le serveur est vide.",['e2']="Redémarrage...",['sc']="Score",['mi']="Ratés",['ac']="Précision",['dica']="Pour discuter, clique ici ou appuie sur \"/\"",['dano']="les briques rouges blessent. n'y touche pas."},
de={['left']="hat das Spiel verlassen",['join']="ist beigetreten",['on']="Spieler online",['l1']="vascao?",['l2']="wo bist du?",['l3']="komm raus. wir sind's nur.",['l4']="das sind sie nicht.",['l5']="nur noch einer übrig.",['l6']="...ist es weg?",['e1']="Der Server ist leer.",['e2']="Neustart...",['sc']="Punkte",['mi']="Fehler",['ac']="Genauigkeit",['dica']="Zum Chatten hier klicken oder \"/\" drücken",['dano']="rote Blöcke tun weh. nicht berühren."},
it={['left']="ha lasciato il gioco",['join']="è entrato nel gioco",['on']="giocatori online",['l1']="vascao?",['l2']="dove sei?",['l3']="esci. siamo solo noi.",['l4']="non sono loro.",['l5']="ne resta solo uno.",['l6']="...se n'è andato?",['e1']="Il server è vuoto.",['e2']="Riavvio...",['sc']="Punti",['mi']="Errori",['ac']="Precisione",['dica']="Per chattare clicca qui o premi \"/\"",['dano']="i blocchi rossi fanno male. non toccarli."},
ru={['left']="покинул игру",['join']="вошёл в игру",['on']="игроков онлайн",['l1']="vascao?",['l2']="где ты?",['l3']="выходи. это просто мы.",['l4']="это не они.",['l5']="остался только один.",['l6']="...он ушёл?",['e1']="Сервер пуст.",['e2']="Перезапуск...",['sc']="Очки",['mi']="Промахи",['ac']="Точность",['dica']="Нажми сюда или \"/\", чтобы писать",['dano']="красные блоки ранят. не трогай их."}}
local function t(k) return (T[L] or T.en)[k] or T.en[k] end
local bar,ei=0,1
local fase='h'            -- h cabecas, e espia, a garras, t por cima, f muro caiu, s agarrado, x fim
local vf='p'              -- p encolhido, o olhando pra cima, f sem muro
local zo,zoA,cx,cy,ax,ay=1,1,640,360,640,360
local ultB,ultV=-9999,-9999
local cabAtiva=0
local HY={0,0,0}; local HA={0,0,0}      -- quanto cada cabeca esta pra fora do muro
local EN=nil
local EY,EA=0,0                          -- o bicho espiando
local muro=0
-- camera que sente a musica: soco de zoom (pz), empurrao na direcao da seta (px,py), tombo (pa), batida do hud (hz) e a nota longa que vai fechando (lz)
local pz,px,py,pa,hz,lz,lzA,ultC=0,0,0,0,0,0,0,-9999
local DX,DY={[0]=-1,0,0,1},{[0]=0,1,-1,0}
local CB={h={.022,.0012,10,.25},e={.035,.0035,18,.5},a={.050,.0070,24,.9},t={.055,.0075,28,1.1},f={.070,.0105,34,1.6},s={.045,.0110,14,1.2},x={0,0,0,0}} -- zoom, tremor, empurrao, graus
local camOn=true
local cm={0,0,0,0,0} -- o que a camera mostra: chega no soco em uns 40 ms, sem pulo seco
local pqF=nil
local pagou,foi,fim=false,false,false
local cont=3
local cap,capN,capT,capD='',0,0,3
local SG={[0]='L','D','U','R'}
local tremor=0
local LOG={}
local function tex(tag,s,x,y,sz,w,al,cor,cam) makeLuaText(tag,s,w or 0,x,y); setTextFont(tag,'roblox.ttf'); setTextSize(tag,sz); setTextAlignment(tag,al or 'center'); setTextColor(tag,cor or 'FFFFFF'); setTextBorder(tag,2,'000000'); setObjectCamera(tag,cam or 'hud'); setProperty(tag..'.antialiasing',true); addLuaText(tag,true) end
local function vis(g,b) setProperty(g..'.visible',b) end
local function img(tag,f,k) makeLuaSprite(tag,'subst/'..f,0,0); scaleObject(tag,k,k); setProperty(tag..'.antialiasing',true); addLuaSprite(tag,false) end
local PG={rs_b="'subst/rs_b','subst/rs_b2'",rs_c="'subst/rs_c','subst/rs_c2','subst/rs_c3'",rs_f="'subst/rs_f','subst/rs_f2'"}
local function anim(tag,f,L_) makeAnimatedLuaSprite(tag,'subst/'..f,0,0); if PG[f] then runHaxeCode("var s=game.getLuaObject('"..tag.."'); var f=Paths.getMultiAtlas(["..PG[f].."]); s.frames=f; return null;") end; for _,a in ipairs(L_) do addAnimationByPrefix(tag,a[1],a[1]..'_',a[2],a[3] or false) end; playAnim(tag,L_[1][1],true); scaleObject(tag,1/.85,1/.85); updateHitbox(tag); setProperty(tag..'.x',0); setProperty(tag..'.y',0); setProperty(tag..'.antialiasing',true); addLuaSprite(tag,false) end
local D4={'L','D','U','R'}
function onCreate()
  local op=getModSetting('language'); L=({['Português']='pt',['Español']='es',['Français']='fr',['Deutsch']='de',['Italiano']='it',['Русский']='ru'})[op] or 'en'
  setPropertyFromClass('openfl.Lib','application.window.title','SUBSTITUTE - Restart'); setPropertyFromClass('flixel.FlxG','mouse.visible',false)
  img('fu','rs_fundo',1/1.2)
  -- atras do muro caido
  local f={{'fi',11,true}}; for _,d in ipairs(D4) do f[#f+1]={'fc'..d,20} end; anim('bf','rs_c',f); vis('bf',false)
  -- cabecas e bicho espiando ficam atras do muro (o recorte ja vem do render)
  for i=0,2 do local a={{'h'..i..'i',4,true}}; for _,d in ipairs(D4) do a[#a+1]={'h'..i..'c'..d,18} end; anim('h'..i,'rs_b',a); setProperty('h'..i..'.visible',false) end
  for i=0,3 do img('mu'..i,'rs_parede'..i,1/1.2); vis('mu'..i,i==0) end
  local e={{'ei',9,true},{'ti',10,true}}; for _,d in ipairs(D4) do e[#e+1]={'ec'..d,18}; e[#e+1]={'tc'..d,20} end; anim('be','rs_b',e); vis('be',false); anim('bd','rs_d',{{'es',15},{'ed',18},{'ts',22}}); vis('bd',false)
  local a={{'ai',9,true},{'ae',22}}; for _,d in ipairs(D4) do a[#a+1]={'ac'..d,24} end; anim('ba','rs_c',a); vis('ba',false)
  local v={}; for _,n in ipairs({'p','o','f'}) do v[#v+1]={n..'i',n=='p' and 11 or 12,true}; for _,d in ipairs(D4) do v[#v+1]={n..'c'..d,20} end end; v[#v+1]={'erra',16}; v[#v+1]={'erraf',16}; anim('vi','rs_v',v)
  anim('bs','rs_c',{{'si',15,true}}); vis('bs',false)
  -- passagens: a mao sai pelo buraco, os tijolos voam, o bicho agarra
  anim('ps','rs_f',{{'as',18},{'qa',24},{'qb',24},{'sa',20}}); vis('ps',false); anim('pq','rs_f',{{'qa',24},{'qb',24}}); vis('pq',false)
end
function onCreatePost()
  for _,p in ipairs({'timeBar','timeTxt','gf','dad','boyfriend','iconP1','iconP2','healthBar','healthBar.bg'}) do vis(p,false) end
  camOn=getPropertyFromClass('backend.ClientPrefs','data.camZooms')~=false; setProperty('camZoomingMult',0); setProperty('isCameraOnForcedPos',true); setProperty('skipCountdown',true); setProperty('showRating',false); setProperty('showComboNum',false); setProperty('showCombo',false)
  makeLuaSprite('sg','subst/rs_sangue',0,0); setObjectCamera('sg','camHUD'); addLuaSprite('sg',false); setProperty('sg.visible',false)
  makeLuaSprite('esc',nil,-150,-100); makeGraphic('esc',1600,950,'000000'); setScrollFactor('esc',0,0); addLuaSprite('esc',true)
  makeLuaSprite('ver','subst/vinheta',0,0); scaleObject('ver',2,2); setObjectCamera('ver','hud'); setProperty('ver.alpha',.55); addLuaSprite('ver',false); setObjectOrder('ver',0)
  -- barra de vida desta fase: a luz da lampada de cima dele, feita de 20 blocos que apagam
  for i=1,20 do makeLuaSprite('lu'..i,nil,400+(i-1)*24,downscroll and 34 or 662); makeGraphic('lu'..i,20,12,'FFFFFF'); setObjectCamera('lu'..i,'hud'); addLuaSprite('lu'..i,true) end
  -- placa de jogadores
  tex('pl','4 PLAYERS',980,downscroll and 640 or 24,17,280,'right','C8D0E8'); setProperty('pl.alpha',0)
  makeLuaSprite('cb',nil,12,downscroll and 96 or 398); makeGraphic('cb',356,150,'1A1A1A'); setProperty('cb.alpha',.5); setObjectCamera('cb','hud'); addLuaSprite('cb',true)
  makeLuaSprite('cb2',nil,12,(downscroll and 96 or 398)+152); makeGraphic('cb2',356,30,'1A1A1A'); setProperty('cb2.alpha',.5); setObjectCamera('cb2','hud'); addLuaSprite('cb2',true)
  local yy=(downscroll and 96 or 398); for i=1,6 do for _,k in ipairs({'cn','ct'}) do tex(k..i,'',20,yy+4+(i-1)*24,17,0,'left','FFFFFF'); setTextFont(k..i,'chat.ttf'); setTextBorder(k..i,1,'40000000') end end
  tex('cdica',t('dica'),20,yy+157,15,0,'left','B4B4B4'); setTextFont('cdica','chat.ttf'); setTextBorder('cdica',0,'000000')
  local od=1; for _,g in ipairs({'cb','cb2','cdica'}) do setObjectOrder(g,od); od=od+1 end; for i=1,6 do setObjectOrder('cn'..i,od); setObjectOrder('ct'..i,od+1); od=od+2 end
  tex('ce','',140,250,54,1000,'center','FFFFFF'); setTextFont('ce',L=='ru' and 'roblox.ttf' or 'bungee.ttf'); setTextBorder('ce',4,'000000'); tex('ce2','',140,330,24,1000,'center','AEB6CC')
  tex('rat','',0,0,22,448,'center'); setTextFont('scoreTxt','roblox.ttf'); setTextSize('scoreTxt',16); setProperty('camHUD.alpha',0); pts()
  runHaxeCode("game.camGame.target=null; for(n in game.unspawnNotes) n.noteSplashData.disabled=true;")
  initSaveData('substitute'); local sk=getDataFromSave('substitute','usa_vidro',false)==true and 'mente' or nil
  if sk then for i=0,7 do setPropertyFromGroup('strumLineNotes',i,'texture','noteSkins/'..sk) end; for i=0,getProperty('unspawnNotes.length')-1 do setPropertyFromGroup('unspawnNotes',i,'texture','noteSkins/'..sk) end end
  runHaxeCode("for(n in game.unspawnNotes) if(n.noteType=='Hurt Note'){ n.texture='noteSkins/dano'; n.hitsound='subst_vidro'; n.hitsoundVolume=0.55; n.missHealth=0.16; } return null;") -- setas de dano
end
function pts() setTextString('scoreTxt',t('sc')..'  '..score..'      '..t('mi')..'  '..misses..'      '..t('ac')..'  '..(hits>0 and string.format('%.1f%%',rating*100) or '--')) end
function onUpdateScore() pts() end
local NM={'lucas_br07','maju.touca','pedrin_2009'}
-- chat do Roblox de 2018: caixa escura, nome colorido, texto branco
local NC={lucas_br07='FD2943',['maju.touca']='DA85F4',pedrin_2009='01A2FF',vascao456='02B857'}
local function chatY() for i=1,6 do local g=LOG[#LOG-6+i]; setTextString('cn'..i,g and g.n and g.n..':' or ''); setTextString('ct'..i,g and g.s or ''); if g then if g.n then setTextColor('cn'..i,NC[g.n] or 'FFFFFF') end; setTextColor('ct'..i,g.c or 'FFFFFF'); setProperty('ct'..i..'.x',g.n and 22+getProperty('cn'..i..'.width') or 20) end end end
local function log_(s,cor,n) LOG[#LOG+1]={s=s,c=cor,n=n}; chatY() end
local function fala(k,n) log_(t(k),nil,n) end
local function troca(n) muro=n; for i=0,3 do vis('mu'..i,i==n) end end
local function placa(n) cont=n; setTextString('pl',n..'/4 '..t('on')) end
local function clarao(a,d,c) runHaxeCode("game.camGame.flash(0x"..(c or 'FFFFFFFF')..","..d..",null,true); return null;") end
local shA,shT,shD=0,0,1
local function treme(a,d) if a>=shA*math.max(0,shT/shD) then shA=a; shT=d; shD=d end end
local function vic(f) vf=f; ultV=-9999; playAnim('vi',f..'i',true) end
local function cab(i,v) HA[i+1]=v end
local EV={
{.1,function() placa(4); doTweenAlpha('esc','esc',.0,3.2,'sineInOut') end},{1.2,function() doTweenAlpha('pl','pl',1,1) end},
{2,function() log_(NM[1]..' '..t('left'),'E8E8E8'); placa(3); tremor=.4 end},{2.9,function() log_(NM[2]..' '..t('left'),'E8E8E8'); placa(2) end},{3.7,function() log_(NM[3]..' '..t('left'),'E8E8E8'); placa(1) end},{3.8,function() doTweenAlpha('hu','camHUD',1,1) end},
{3.95,function() cab(0,1) end},{4.6,function() cab(0,0) end},{4.95,function() cab(1,1) end},{5.7,function() cab(1,0) end},{5.95,function() cab(2,1) end},{6.8,function() cab(2,0) end},{6.9,function() fala('l1','pedrin_2009') end},
{7.8,function() fase='e'; EA=1; ax=600; zoA=1.05 end},{10,function() ax=660 end},{12,function() ax=600 end},{14,function() ax=670; zoA=1.09 end},{16,function() ax=600; zoA=1.05 end},{18,function() ax=660 end},{20,function() ax=600; zoA=1.10 end},{22,function() ax=660 end},{23.25,function() EA=0; zoA=1 end},
{20.6,function() log_(t('dano'),'FF6A5A') end},{23.85,function() fase='h'; vis('be',false); cab(0,1); ax=640; fala('l2','lucas_br07') end},{25,function() cab(0,.35) end},{25.8,function() cab(1,1) end},{27,function() cab(1,.35) end},{27.8,function() cab(2,1); fala('l3','maju.touca') end},{29,function() cab(2,.35) end},{29.8,function() cab(0,1); cab(1,1) end},{31,function() cab(0,.35); cab(1,.35) end},{31.8,function() cab(0,1) end},{32.8,function() cab(1,1); cab(0,.5) end},{34,function() cab(1,.35) end},{35.8,function() cab(2,1) end},{36.8,function() for i=0,2 do cab(i,0) end; fala('l4','vascao456') end},
{38,function() fase='e'; EA=1 end},{39,function() EA=0; zoA=1.06 end},
{39.95,function() vis('be',false); vis('bd',false); EN=nil; EY=0; EA=0; fase='a'; troca(1); treme(.012,.25); playSound('subst_golpe',.6) end},{40.5,function() troca(2); vis('pq',true); playAnim('pq','qa',true); vis('ba',true); playAnim('ba','ae',true); ultB=getSongPosition(); treme(.02,.35); playSound('subst_queda',.7); clarao(0,.12,'55FFFFFF') end},{42,function() ax=600; zoA=1.10 end},{44,function() ax=670 end},{46,function() ax=610 end},{48,function() ax=640; zoA=1.15; fala('l5','lucas_br07') end},{52,function() zoA=1.10 end},
{55.7,function() vis('ba',false); vis('ps',true); playAnim('ps','as',true); zoA=1.22; ax=640; ay=400; doTweenAlpha('hu','camHUD',.55,.4) end},{57.2,function() fala('l6','vascao456') end},{58,function() vic('o') end},{60.6,function() doTweenAlpha('hu','camHUD',1,1) end},{61.2,function() zoA=1.30 end},
{62.95,function() fase='t'; EY=0; EA=1; zo=1.05; zoA=1; ay=360; treme(.03,.6); clarao(0,.3,'66FF2A14'); playSound('subst_queda',.8) end},{66,function() ax=665; zoA=1.05 end},{68,function() ax=610 end},{70,function() ax=670 end},{72,function() ax=600; zoA=1.08 end},{74,function() ax=670 end},{76,function() ax=610; zoA=1.12 end},{78,function() ax=640; zoA=1.05 end},
{79.95,function() fase='f'; EN=nil; vis('bd',false); vis('be',false); vis('bf',true); troca(3); vic('f'); vis('pq',true); playAnim('pq','qb',true); treme(.04,.8); clarao(0,.12,'55FFFFFF'); playSound('subst_queda',1); zo=1.12; zoA=1.0 end},{84,function() zoA=1.05 end},{88,function() zoA=1.10; ax=640 end},
{91.7,function() vis('bf',false); vis('ps',true); playAnim('ps','sa',true) end},{91.95,function() fase='s'; treme(.03,.5); clarao(0,.3,'88FF2A14'); zo=1.10; zoA=1.02; ay=360 end},{95,function() zoA=1.08 end},{98,function() zoA=1.22; ay=300 end},
{99.4,function() criaVideo() end},{99.9,function() doTweenAlpha('hu','camHUD',0,.2) end},{100.15,function() tocaVideo() end},
{102.74,function() tiraVideo(); vis('sg',true); setProperty('sg.alpha',1); doTweenY('sgy','sg',46,2.6,'sineIn'); doTweenAlpha('sga','sg',0,2.6,'cubeIn'); vis('bs',false); setProperty('esc.alpha',1); fase='x'; setProperty('camHUD.alpha',1); for i=1,20 do vis('lu'..i,false) end; vis('scoreTxt',false); for i=0,7 do setPropertyFromGroup('strumLineNotes',i,'visible',false) end; LOG={}; chatY(); setTextString('ce',t('e1')); setTextString('ce2','0/4 '..t('on')); setProperty('pl.alpha',0) end},
{104.2,function() setTextString('ce',t('e2')); setTextString('ce2','') end},
{105.9,function() setTextString('ce',''); setProperty('ce2.y',300); setTextString('ce2',''); troca(0); vis('vi',false); doTweenAlpha('esc','esc',.35,3) end},
{106,function() log_('GhostyRafa '..t('join'),'E8E8E8') end},{107,function() log_('Tetxxs '..t('join'),'E8E8E8') end},{108,function() log_('KCMGCM '..t('join'),'E8E8E8') end},{109,function() log_('Estefv666 '..t('join'),'E8E8E8'); setTextString('ce2','4/4 '..t('on')) end},{110.2,function() doTweenAlpha('esc','esc',1,1.2); doTweenAlpha('hu','camHUD',0,1.2) end}}
function criaVideo() runHaxeCode([[ var v=game.startVideo('subst_restart',true,false,false,false); setVar('rsv',v); if(v!=null){ v.cameras=[game.camGame]; v.scrollFactor.set(0,0); game.remove(v); game.insert(game.members.indexOf(game.getLuaObject('esc')),v); v.alpha=0.001; } return null; ]]) end
local video=false
function tocaVideo() video=true; zo=1; zoA=1; cx=640; ax=640; cy=360; ay=360; runHaxeCode([[ var v=getVar('rsv'); if(v!=null){ v.alpha=1; v.play(); } return null; ]]) end
function tiraVideo() if not video then return end; video=false; runHaxeCode([[ var v=getVar('rsv'); setVar('rsv',null); if(v!=null){ v.visible=false; game.remove(v); try{ v.destroy(); }catch(e:Dynamic){} } game.videoCutscene=null; return null; ]]) end
function opponentNoteHit(id,d,ty,su)
  local cb=CB[fase]
  if su then ultB=getSongPosition(); ultC=ultB; lzA=cb[1]*1.5; treme(cb[2]*.75,.12); return end
  if camOn then pz=math.min(.13,pz*.5+cb[1]); px=px*.4+DX[d]*cb[3]; py=py*.4+DY[d]*cb[3]*.7; pa=(d==0 and -1 or d==3 and 1 or pa>0 and -.45 or .45)*cb[4]; hz=math.min(.05,hz*.5+cb[1]*.45) end
  treme(cb[2],.17)
  ultB=getSongPosition(); tremor=math.max(tremor,.12)
  local h=({A1=0,A2=1,A3=2})[ty]
  if fase=='h' and h then cabAtiva=h; playAnim('h'..h,'h'..h..'c'..SG[d],true); HA[h+1]=1
  elseif fase=='e' then playAnim('be','ec'..SG[d],true) elseif fase=='a' then playAnim('ba','ac'..SG[d],true); treme(.004,.10)
  elseif fase=='t' then playAnim('be','tc'..SG[d],true) elseif fase=='f' then playAnim('bf','fc'..SG[d],true); treme(.003,.08) elseif fase=='s' then treme(.010,.16); end
end
local RN={sick={'ADMIN!','7DE3FF'},good={'PRO','9BFF8A'},bad={'NOOB','FFD23C'},shit={'OOF','FF6A5A'}}
function goodNoteHit(id,d,ty,su) ultV=getSongPosition()
  if su then ultC=ultV; lzA=.03; return end
  if camOn then pz=math.min(.09,pz*.5+.022); px=px*.4+DX[d]*13; py=py*.4+DY[d]*9; pa=pa*.5+DX[d]*.35; hz=math.min(.03,hz*.5+.010) end
  playAnim('vi',vf..'c'..SG[d],true); local r=RN[getPropertyFromGroup('notes',id,'rating') or '']; if r then setTextString('rat',r[1]..(combo>4 and '  '..combo or '')); setTextColor('rat',r[2]); cancelTween('rf'); setProperty('rat.alpha',1); doTweenAlpha('rf','rat',0,.7,'quadIn') end end
function noteMiss() ultV=getSongPosition(); playAnim('vi',vf=='f' and 'erraf' or 'erra',true) end
function onUpdatePost(e)
  e=e*(playbackRate or 1)
  if inGameOver then return end
  local ms=getSongPosition(); bar=ms/(stepCrochet*16)
  while EV[ei] and bar>=EV[ei][1] do EV[ei][2](); ei=ei+1 end
  if ms-ultV>360 and getProperty('vi.animation.curAnim.name')~=vf..'i' then playAnim('vi',vf..'i',true) end
  local par=ms-ultB>360
  if fase=='h' then for i=0,2 do if (par or i~=cabAtiva) and getProperty('h'..i..'.animation.curAnim.name')~='h'..i..'i' then playAnim('h'..i,'h'..i..'i',true) end end
  elseif par then
    if (fase=='e' or fase=='t') and getProperty('be.animation.curAnim.name')~=fase..'i' then playAnim('be',fase..'i',true) end
    if fase=='a' and getProperty('ba.animation.curAnim.name')~='ai' then playAnim('ba','ai',true) end
    if fase=='f' and getProperty('bf.animation.curAnim.name')~='fi' then playAnim('bf','fi',true) end
  end
  -- cabecas sobem e descem por tras do muro: o recorte de baixo acompanha a borda
  for i=0,2 do local k=i+1; HY[k]=HY[k]+(HA[k]-HY[k])*math.min(1,e*9); local g='h'..i; local on=HY[k]>.02 and fase=='h'; vis(g,on); if on then setProperty(g..'.y',(1-HY[k])*190+4*math.sin(ms/1000*2.1+i*2)) end end
  -- tijolo comeca atras dele e passa pra frente quando ja chegou perto da camera
  if getProperty('pq.visible') then local f=getProperty('pq.animation.curAnim.curFrame')>=9; if f~=pqF then pqF=f; setObjectOrder('pq',f and getObjectOrder('ps')+1 or getObjectOrder('vi')) end end
  if getProperty('ps.visible') and getProperty('ps.animation.curAnim.name')=='sa' and getProperty('ps.animation.curAnim.curFrame')>=5 then vis('vi',false) end
  for _,g in ipairs({'ps','pq'}) do if getProperty(g..'.visible') and getProperty(g..'.animation.curAnim.finished') then if getProperty(g..'.animation.curAnim.name')=='sa' then vis('bs',true); playAnim('bs','si',true) end; vis(g,false) end end
  if EA~=EY then EY=EA; local n=EA>0 and (fase=='t' and 'ts' or 'es') or 'ed'; vis('be',false); vis('bd',true); playAnim('bd',n,true); EN=n end
  if EN and getProperty('bd.animation.curAnim.finished') then vis('bd',false); if EN~='ed' then vis('be',true) end; EN=nil end
  tremor=math.max(0,tremor-e); setProperty('vi.x',(tremor>0 and math.sin(ms*.09)*1.6 or 0)+math.sin(ms*.05)*.6)
  local hp=getHealth()/2; if fase~='x' then for i=1,20 do local on=(i-.5)/20<=hp; setProperty('lu'..i..'.alpha',on and .92 or .16); setProperty('lu'..i..'.color',getColorFromHex(on and (hp<.3 and 'FF6A5A' or 'FFE9A8') or '50566A')) end end
  local sx=getPropertyFromGroup('playerStrums',0,'x') or 732; setProperty('rat.x',sx); setProperty('rat.y',downscroll and 510 or 172)
  zo=zo+(zoA-zo)*math.min(1,e*2.2); cx=cx+(ax-cx)*math.min(1,e*2.2); cy=cy+(ay-cy)*math.min(1,e*2.2)
  local f=bar>=40 and bar<55.8 or bar>=64 and bar<92; local b=f and math.max(0,1-(bar*4%1)*3)*.012 or bar>=92 and bar<99.9 and math.max(0,1-(bar*2%1)*3)*.02 or 0
  shT=math.max(0,shT-e); local sh=shA*math.max(0,shT/shD); if ms-ultC>140 then lzA=0 end
  local function volta(v,k) return v*math.exp(-e*k) end; pz=volta(pz,7); px=volta(px,5.5); py=volta(py,5.5); pa=volta(pa,6); hz=volta(hz,8); lz=lz+(lzA-lz)*math.min(1,e*(lzA>lz and 2.4 or 5))
  if fase=='x' or video then pz,px,py,pa,hz,lz=0,0,0,0,0,0 end
  for i,v in ipairs({pz,px,py,pa,hz}) do cm[i]=cm[i]+(v-cm[i])*(1-math.exp(-e*34)) end; if video or fase=='x' then for i=1,5 do cm[i]=0 end end
  setProperty('camGame.angle',cm[4]); do local k=1+math.abs(cm[4])*.032; setProperty('camGame.flashSprite.scaleX',k); setProperty('camGame.flashSprite.scaleY',k) end; setProperty('camHUD.zoom',1+cm[5]+b*.6)
  local z=math.max(zo+b,1)+sh*2.1+cm[1]+lz+math.abs(cm[4])*.034+(math.abs(cm[2])+math.abs(cm[3]))/560; setProperty('camGame.zoom',z); local zc=z/(1+math.abs(cm[4])*.032); local mx,my=math.max(0,640-640/zc),math.max(0,360-360/zc); setProperty('camGame.scroll.x',math.max(-mx,math.min(mx,cx+cm[2]-640+(sh>0 and (math.random()*2-1)*sh*1280 or 0)))); setProperty('camGame.scroll.y',math.max(-my,math.min(my,cy+cm[3]-360+(sh>0 and (math.random()*2-1)*sh*720 or 0))))
end
function onPause() if video then runHaxeCode('var v=getVar("rsv"); if(v!=null) v.pause(); return null;') end end
function onResume() if video then runHaxeCode('var v=getVar("rsv"); if(v!=null) v.resume(); return null;') end end
function onGameOver() tiraVideo() end
function onEndSong()
  if not botPlay and not pagou and not getProperty('practiceMode') then pagou=true
    local a=rating or 0; local g=(a>=.95 and 130) or (a>=.90 and 90) or (a>=.80 and 60) or 25; g=math.floor(g*(difficultyName=='Hard' and 1.5 or 1)); if misses==0 and hits>20 then g=g+30; unlockAchievement('sub_admin') end
    setDataFromSave('substitute','rbx',(tonumber(getDataFromSave('substitute','rbx',0)) or 0)+g); flushSaveData('substitute')
    if not foi then runHaxeCode("import backend.Highscore; import backend.Song; Highscore.saveScore(Song.loadedSongName, game.songScore, PlayState.storyDifficulty, game.ratingPercent); return null;") end end
  if not foi then foi=true; loadSong('Server Lobby',1); return Function_Stop end
end
function onDestroy() setPropertyFromClass('openfl.Lib','application.window.title','SUBSTITUTE') end

function onGameOverStart() setProperty('camGame.flashSprite.scaleX',1); setProperty('camGame.flashSprite.scaleY',1); setProperty('camGame.angle',0); setProperty('camHUD.zoom',1) end
