luaDebugMode=false
-- SUBSTITUTE - 2010 HUD, chat, connection, dodges, stealth, scene events
local SONGS={['Normal Match']='match',['Reconnected']='recon',['Dont Leave']='leave',['Full Servers']='servers',['Voice Call']='voice',['Hold On']='hold',['Delete']='delete',['DELETE']='delete'}
local SEM2={voice=true,hold=true,delete=true}
local S=nil
local L='en'
local T={
en={v1='they are just hanging there',v2='thats not them',v3='come closer',v4='stay behind me',w1='I GOT HIM',w2='LET GO OF HIM',w3='dont stop singing',w4='go. im staying',m6='back',d8='dont go',d1='why did you stop playing',d2='we can still play',d3='i am you',d4='you are the last one',d5='s t o p',d6='please',d7='no.',n1='this place feels wrong',n2='breathe. im right here',n3='i cant stay in this box',n4='sit down!!',n5='shhh',n6='what if i just leave',k1='GET READY TO HOLD',k2='HOLD',k3='DO NOT LET GO',k4='RELEASE!',k5='GET READY',k6='PRESS NOW!',k7='DODGED!',ai1='MADE WITH THE HELP OF AI',ai2='This game was built with AI assistance.\nIt is not AI slop: the ideas, the characters\nand every choice were directed by GhostyRafa.',ai3='Press ENTER',close='This server will shut down in %s',conn='Connection',players='Players',left='%s has left the game.',joined='%s has joined the game.',recon='%s has reconnected.',press='To chat click here or press "/" key',dodge='SPACE',hold='HOLD SPACE - DON\'T BREATHE',lost='You have been disconnected.',lost2='Connection to the server was lost.',b1='Reconnect',b2='Leave',leaveq='Are you sure you want to leave the game?',phone='i got dropped, can\'t get back in',phone2='who is on my account?',you='(you)',
 m1='build a house',m2='ill place the roof',m3='gg',m4='brb',m5='my net is dying',r1='rafa?',r2='u ok?',r3='why arent you talking',f1='gg',f2='gg gg gg',h1='dont move',h2='its right there',h3='im leaving',h4='dont leave. thats how it gets you',s1='RUN',s2='these servers are full',s3='why are they all smiling',e1='we lost it',e2='...',now='Now loading: %s'},
pt={v1='eles tao so pendurados ali',v2='esses nao sao eles',v3='chega mais perto',v4='fica atras de mim',w1='PEGUEI ELE',w2='SOLTA ELE',w3='nao para de cantar',w4='vai. eu fico',m6='voltei',d8='nao vai',d1='pq tu parou de jogar',d2='a gente ainda pode jogar',d3='eu sou voce',d4='tu e o ultimo',d5='p a r a',d6='por favor',d7='nao.',n1='esse lugar ta errado',n2='respira. eu to aqui',n3='nao aguento mais essa caixa',n4='senta!!',n5='shhh',n6='e se eu so sair do jogo',k1='PREPARE-SE PARA SEGURAR',k2='SEGURE',k3='NÃO SOLTE',k4='PODE SOLTAR!',k5='PREPARE-SE',k6='APERTE AGORA!',k7='DESVIOU!',ai1='FEITO COM AJUDA DE IA',ai2='Este jogo foi feito com o auxílio de inteligência artificial.\nNão é AI slop: as ideias, os personagens\ne cada escolha foram dirigidos por GhostyRafa.',ai3='Aperte ENTER',close='O servidor vai fechar em %s',conn='Conexão',players='Jogadores',left='%s saiu do jogo.',joined='%s entrou no jogo.',recon='%s reconectou.',press='Para falar clique aqui ou aperte "/"',dodge='ESPAÇO',hold='SEGURE ESPAÇO - NÃO RESPIRE',lost='Você foi desconectado.',lost2='A conexão com o servidor foi perdida.',b1='Reconectar',b2='Sair',leaveq='Tem certeza que quer sair do jogo?',phone='caí, não consigo voltar',phone2='quem tá na minha conta?',you='(você)',
 m1='bora fazer uma casa',m2='eu boto o telhado',m3='gg',m4='ja volto',m5='minha net ta morrendo',r1='rafa?',r2='ta tudo bem?',r3='pq tu nao fala nada',f1='gg',f2='gg gg gg',h1='nao se mexe',h2='ele ta bem ali',h3='vou sair',h4='nao sai. e assim que ele te pega',s1='CORRE',s2='esses servidores tao cheios',s3='pq eles tao todos sorrindo',e1='a gente despistou',e2='...',now='Carregando: %s'},
es={v1='estan colgados ahi',v2='esos no son ellos',v3='acercate',v4='quedate detras de mi',w1='LO TENGO',w2='SUELTALO',w3='no dejes de cantar',w4='ve. yo me quedo',m6='volvi',d8='no te vayas',d1='por que dejaste de jugar',d2='aun podemos jugar',d3='yo soy tu',d4='eres el ultimo',d5='p a r a',d6='por favor',d7='no.',n1='este lugar esta mal',n2='respira. estoy aqui',n3='no aguanto mas en esta caja',n4='sientate!!',n5='shhh',n6='y si salgo del juego',k1='PREPÁRATE PARA MANTENER',k2='MANTÉN',k3='NO SUELTES',k4='¡SUELTA!',k5='PREPÁRATE',k6='¡PULSA AHORA!',k7='¡ESQUIVADO!',ai1='HECHO CON AYUDA DE IA',ai2='Este juego se hizo con ayuda de inteligencia artificial.\nNo es AI slop: las ideas, los personajes\ny cada decisión fueron dirigidos por GhostyRafa.',ai3='Pulsa ENTER',close='El servidor se cerrará en %s',conn='Conexión',players='Jugadores',left='%s salió del juego.',joined='%s entró al juego.',recon='%s se reconectó.',press='Para hablar haz clic aquí o pulsa "/"',dodge='ESPACIO',hold='MANTÉN ESPACIO - NO RESPIRES',lost='Te has desconectado.',lost2='Se perdió la conexión con el servidor.',b1='Reconectar',b2='Salir',leaveq='¿Seguro que quieres salir del juego?',phone='me caí, no puedo volver',phone2='¿quién está en mi cuenta?',you='(tú)',
 m1='hagamos una casa',m2='yo pongo el techo',m3='gg',m4='ya vuelvo',m5='mi internet se muere',r1='rafa?',r2='estas bien?',r3='por que no hablas',f1='gg',f2='gg gg gg',h1='no te muevas',h2='esta ahi mismo',h3='me voy',h4='no salgas. asi te atrapa',s1='CORRE',s2='estos servers estan llenos',s3='por que todos sonrien',e1='lo perdimos',e2='...',now='Cargando: %s'},
fr={v1='ils pendent juste la',v2='c est pas eux',v3='approche',v4='reste derriere moi',w1='JE LE TIENS',w2='LACHE LE',w3='arrete pas de chanter',w4='vas-y. je reste',m6='me revoila',d8='pars pas',d1='pourquoi t as arrete de jouer',d2='on peut encore jouer',d3='je suis toi',d4='t es le dernier',d5='a r r e t e',d6='pitie',d7='non.',n1='cet endroit est bizarre',n2='respire. je suis la',n3='j en peux plus de cette caisse',n4='assieds-toi !!',n5='chut',n6='et si je quittais le jeu',press='Pour parler, clique ici ou appuie sur "/"',m2='je mets le toit',m3='gg',m4='je reviens',m5='ma co est morte',r1='rafa ?',r2='ca va ?',r3='pourquoi tu parles pas',f1='gg',f2='gg gg gg',h1='bouge pas',h2='il est juste la',s2='ces serveurs sont pleins',s3='pourquoi ils sourient tous',e1='on l a seme',e2='...',now='Chargement : %s',k1='PRÉPARE-TOI À MAINTENIR',k2='MAINTIENS',k3='NE LÂCHE PAS',k4='RELÂCHE !',k5='PRÉPARE-TOI',k6='APPUIE MAINTENANT !',k7='ESQUIVÉ !',ai1='FAIT AVEC L\'AIDE DE L\'IA',ai2='Ce jeu a été réalisé avec l\'aide de l\'IA.\nCe n\'est pas de l\'AI slop : idées, personnages\net choix ont été dirigés par GhostyRafa.',ai3='Appuie sur ENTRÉE',close='Le serveur va fermer dans %s',conn='Connexion',players='Joueurs',left='%s a quitté la partie.',joined='%s a rejoint la partie.',recon='%s s\'est reconnecté.',dodge='ESPACE',hold='MAINTIENS ESPACE - NE RESPIRE PAS',lost='Vous avez été déconnecté.',lost2='La connexion au serveur est perdue.',b1='Reconnecter',b2='Quitter',leaveq='Voulez-vous vraiment quitter la partie ?',phone='j\'ai déco, impossible de revenir',phone2='qui est sur mon compte ?',you='(toi)',h3='je quitte',h4='ne quitte pas. c\'est comme ça qu\'il t\'attrape',s1='COURS'},
de={v1='die hängen da einfach',v2='das sind sie nicht',v3='komm näher',v4='bleib hinter mir',w1='ICH HAB IHN',w2='LASS IHN LOS',w3='sing weiter',w4='geh. ich bleib hier',m6='bin wieder da',d8='geh nicht',d1='warum hast du aufgehört zu spielen',d2='wir können noch spielen',d3='ich bin du',d4='du bist der letzte',d5='h ö r  a u f',d6='bitte',d7='nein.',n1='hier stimmt was nicht',n2='atme. ich bin da',n3='ich halts hier nicht mehr aus',n4='setz dich!!',n5='psst',n6='und wenn ich einfach rausgehe',press='Zum Chatten hier klicken oder "/" drücken',m2='ich mach das dach',m3='gg',m4='bin gleich wieder da',m5='mein netz spinnt',r1='rafa?',r2='alles ok?',r3='warum sagst du nix',f1='gg',f2='gg gg gg',h1='nicht bewegen',h2='er ist genau da',s2='diese server sind voll',s3='warum lächeln die alle',e1='wir haben ihn abgehängt',e2='...',now='Lädt: %s',k1='GLEICH HALTEN',k2='HALTEN',k3='NICHT LOSLASSEN',k4='LOSLASSEN!',k5='BEREIT MACHEN',k6='JETZT DRÜCKEN!',k7='AUSGEWICHEN!',ai1='MIT HILFE VON KI GEMACHT',ai2='Dieses Spiel entstand mit Hilfe von KI.\nEs ist kein AI slop: Ideen, Figuren und\nalle Entscheidungen stammen von GhostyRafa.',ai3='ENTER drücken',close='Der Server schließt in %s',conn='Verbindung',players='Spieler',left='%s hat das Spiel verlassen.',joined='%s ist dem Spiel beigetreten.',recon='%s ist wieder verbunden.',dodge='LEERTASTE',hold='LEERTASTE HALTEN - NICHT ATMEN',lost='Verbindung getrennt.',lost2='Die Verbindung zum Server ist abgebrochen.',b1='Neu verbinden',b2='Verlassen',leaveq='Willst du das Spiel wirklich verlassen?',phone='bin rausgeflogen, komm nicht rein',phone2='wer ist auf meinem account?',you='(du)',h3='ich gehe raus',h4='geh nicht. so kriegt er dich',s1='LAUF'},
it={v1='sono appesi li',v2='quelli non sono loro',v3='vieni piu vicino',v4='stai dietro di me',w1='L HO PRESO',w2='LASCIALO',w3='non smettere di cantare',w4='vai. io resto',m6='sono tornato',d8='non andare',d1='perche hai smesso di giocare',d2='possiamo ancora giocare',d3='io sono te',d4='sei l ultimo',d5='b a s t a',d6='ti prego',d7='no.',n1='questo posto e strano',n2='respira. sono qui',n3='non ce la faccio piu qui dentro',n4='siediti!!',n5='shhh',n6='e se uscissi e basta',press='Per scrivere clicca qui o premi "/"',m2='metto io il tetto',m3='gg',m4='torno subito',m5='mi muore la rete',r1='rafa?',r2='tutto ok?',r3='perche non parli',f1='gg',f2='gg gg gg',h1='non muoverti',h2='e proprio li',s2='questi server sono pieni',s3='perche sorridono tutti',e1='l abbiamo seminato',e2='...',now='Caricamento: %s',k1='PREPARATI A TENERE',k2='TIENI PREMUTO',k3='NON MOLLARE',k4='LASCIA!',k5='PREPARATI',k6='PREMI ORA!',k7='SCHIVATO!',ai1='FATTO CON L\'AIUTO DELL\'IA',ai2='Questo gioco è stato creato con l\'aiuto dell\'IA.\nNon è AI slop: idee, personaggi e ogni\nscelta sono stati diretti da GhostyRafa.',ai3='Premi INVIO',close='Il server chiuderà tra %s',conn='Connessione',players='Giocatori',left='%s ha lasciato il gioco.',joined='%s è entrato nel gioco.',recon='%s si è riconnesso.',dodge='SPAZIO',hold='TIENI SPAZIO - NON RESPIRARE',lost='Sei stato disconnesso.',lost2='Connessione al server persa.',b1='Riconnetti',b2='Esci',leaveq='Vuoi davvero lasciare il gioco?',phone='sono caduto, non riesco a rientrare',phone2='chi c\'è sul mio account?',you='(tu)',h3='io esco',h4='non uscire. è così che ti prende',s1='CORRI'},
ru={v1='они просто висят там',v2='это не они',v3='подойди ближе',v4='держись за мной',w1='Я ДЕРЖУ ЕГО',w2='ОТПУСТИ ЕГО',w3='не переставай петь',w4='иди. я остаюсь',m6='я вернулся',d8='не уходи',d1='почему ты перестал играть',d2='мы ещё можем поиграть',d3='я это ты',d4='ты последний',d5='с т о й',d6='пожалуйста',d7='нет.',n1='тут что-то не так',n2='дыши. я рядом',n3='я больше не могу тут сидеть',n4='сядь!!',n5='тссс',n6='а если я просто выйду',press='Нажми сюда или "/", чтобы писать',m2='я поставлю крышу',m3='гг',m4='ща вернусь',m5='инет умирает',r1='рафа?',r2='ты норм?',r3='почему ты молчишь',f1='гг',f2='гг гг гг',h1='не двигайся',h2='он прямо там',s2='эти серверы полные',s3='почему они все улыбаются',e1='оторвались',e2='...',now='Загрузка: %s',k1='ГОТОВЬСЯ ДЕРЖАТЬ',k2='ДЕРЖИ',k3='НЕ ОТПУСКАЙ',k4='ОТПУСКАЙ!',k5='ГОТОВЬСЯ',k6='ЖМИ!',k7='УВЕРНУЛСЯ!',ai1='СДЕЛАНО С ПОМОЩЬЮ ИИ',ai2='Эта игра создана с помощью ИИ.\nЭто не AI slop: идеями, персонажами\nи каждым решением руководил GhostyRafa.',ai3='Нажми ENTER',close='Сервер закроется через %s',conn='Связь',players='Игроки',left='%s вышел из игры.',joined='%s вошёл в игру.',recon='%s снова в игре.',dodge='ПРОБЕЛ',hold='ДЕРЖИ ПРОБЕЛ - НЕ ДЫШИ',lost='Вы отключены.',lost2='Соединение с сервером потеряно.',b1='Войти снова',b2='Выйти',leaveq='Точно выйти из игры?',phone='меня выкинуло, не могу зайти',phone2='кто на моём аккаунте?',you='(ты)',h3='я выхожу',h4='не выходи. так он и ловит',s1='БЕГИ'}}
local TOQ=buildTarget=='android' or buildTarget=='ios'
if TOQ then for k,v in pairs({en='TAP to continue',pt='Toque para continuar',es='Toca para continuar',fr='Touche pour continuer',it='Tocca per continuare',de='Zum Fortfahren tippen',ru='Коснись, чтобы продолжить'}) do if T[k] then T[k].ai3=v end end end
local function t(k) local r=T[L] and T[L][k]; return r or T.en[k] or k end
local N={raf='GhostyRafa',ste='Tetxxs',kau='KCMGCM',est='Estefv666'}
local C={raf='FF6A50',ste='4FB0FF',kau='F5CD30',est='4B974B',sys='FFFFFF'}
local estagio=0
local function tira(tag,...) for _,t in ipairs({...}) do cancelTween(t) end; if luaSpriteExists(tag) then removeLuaSprite(tag,true) end end
local base=0          -- y do HUD de baixo (upscroll) / de cima (downscroll)
local linhas={}
local aviso={txt=nil,ate=0}
local atk=nil
local olha=nil
local foco={}
local treme=0
local alvo={x=1280,y=850,z=.62}
local hits,total=0,1
local jogou=false
local tempo=0
local hscript=false
local function tex(tag,s,x,y,sz,w,al,cor)
  makeLuaText(tag,s,w or 0,x,y); setTextFont(tag,'roblox.ttf'); setTextSize(tag,sz); setTextAlignment(tag,al or 'left'); setTextColor(tag,cor or 'FFFFFF'); setTextBorder(tag,1.5,'000000'); setProperty(tag..'.antialiasing',true); addLuaText(tag,true)
end
local function img(tag,f,x,y,cam,al)
  makeLuaSprite(tag,f,x,y); setObjectCamera(tag,cam or 'hud'); if al then setProperty(tag..'.alpha',al) end; addLuaSprite(tag,true)
end
local function cheio(tag,cor,al,cam)
  makeLuaSprite(tag,nil,-40,-40); makeGraphic(tag,1360,800,cor); setObjectCamera(tag,cam or 'other'); setProperty(tag..'.alpha',al or 0); addLuaSprite(tag,true)
end
-- ================= personagens extras
local function extra(tag,char,antes)
  runHaxeCode("import objects.Character; var c=new Character(0,0,'"..char.."');c.x=c.positionArray[0];c.y=c.positionArray[1];setVar('"..tag.."',c);game.insert(game.members.indexOf(game."..antes.."),c);"); EXT[tag]=true
end
-- encaixe: nota longa nao recomeca a pose a cada pedacinho, e nota rapida entra ja no meio do gesto
FRM={}; ENC={}
function quadroDe(tag) local a=getProperty(tag..'.animation.curAnim.name'); return type(a)=='string' and a or '',tonumber(getProperty(tag..'.animation.curAnim.curFrame')) or 0 end
function encaixa(tag,sus)
  local n=quadroDe(tag); local o=FRM[tag] or {n='',f=0}; local p=getSongPosition(); local dt=p-(ENC[tag] or -9999); ENC[tag]=p
  if string.sub(n,1,4)~='sing' then return end
  if sus and o.n==n then setProperty(tag..'.animation.curAnim.curFrame',o.f); return end
  if tag=='boyfriend' and OMBON and not string.find(n,'miss') then
    -- golpe de martelo: um so comeca quando o outro ja passou pelo alvo
    if string.sub(o.n,1,4)=='sing' and o.f<6 and dt<330 then PEND=n; callMethod('boyfriend.playAnim',{o.n,true}); setProperty('boyfriend.animation.curAnim.curFrame',o.f) elseif dt<330 then setProperty('boyfriend.animation.curAnim.curFrame',1) end
    return
  end
  if not sus and dt<300 and string.sub(o.n,1,4)=='sing' then setProperty(tag..'.animation.curAnim.curFrame',o.n==n and 3 or 2) end
end
function guardaQuadros()
  for _,k in ipairs({'boyfriend','dad','steph','kaua','raf'}) do if k=='boyfriend' or k=='dad' or EXT[k] then local n,f=quadroDe(k); local o=FRM[k]; if o then o.n=n; o.f=f else FRM[k]={n=n,f=f} end end end
  if PEND and OMBON then local o=FRM.boyfriend; if string.sub(o.n,1,4)~='sing' or string.find(o.n,'miss') then PEND=nil elseif o.f>=6 then callMethod('boyfriend.playAnim',{PEND,true}); setProperty('boyfriend.animation.curAnim.curFrame',1); setProperty('boyfriend.holdTimer',0); PEND=nil end end
end
EXT={}
local function anim(tag,a,sus) callMethod(tag..'.playAnim',{a,true}); setProperty(tag..'.holdTimer',0); if string.sub(a,1,4)=='sing' then encaixa(tag,sus) end end
-- ================= HUD
local function montaHUD()
  for _,p in ipairs({'healthBar','iconP1','iconP2','scoreTxt','timeBar','timeTxt'}) do setProperty(p..'.visible',false) end
  base=downscroll and 34 or 530
  img('pchat','subst/painel_chat',8,base,'hud',.95)
  tex('pchat_t',t('press'),24,base+152,13,400,'left','202020'); setTextBorder('pchat_t',0,'000000')
  local ly=downscroll and 550 or 36
  local lw,lx=160,0
  lx=554 -- meio exato entre as setas (elas podem ainda nao existir aqui, por causa das cutscenes)
  if S=='servers' then lx=12; ly=downscroll and 150 or 440 end
  if middlescroll then lx=20; ly=downscroll and 410 or 200 end
  img('plista','subst/painel_lista',lx,ly); setGraphicSize('plista',lw,126); updateHitbox('plista')
  tex('plista_t',t('players'),lx,ly+5,13,lw,'center')
  for i,k in ipairs({'est','raf','ste','kau'}) do
    tex('pl_'..k,N[k],lx+8,ly+8+i*23,13,0,'left',C[k]); tex('ps_'..k,'0',lx+lw-58,ly+8+i*23,13,52,'right')
  end
  for i=1,5 do img('sinal'..i,'subst/sinal'..i,1062+i*38-10,base+170-(i*24+8)) end
  tex('conn',t('conn'),1020,base+4,17,250,'right')
  makeLuaSprite('barrah',nil,0,downscroll and 694 or 0); makeGraphic('barrah',1280,26,'000000'); setProperty('barrah.alpha',.55); setObjectCamera('barrah','hud'); addLuaSprite('barrah',true)
  tex('hint','',0,downscroll and 697 or 3,17,1280,'center')
end
function icoOp(n) end
local cont=0
local chatV=0
function chat(quem,msg)
  chatV=4.6; playSound('subst_clique',.25)
  cont=cont+1; local id=cont
  table.insert(linhas,id)
  if quem=='sys' then tex('ca'..id,msg,24,0,16,0,'left','FFFFFF')
  else tex('ca'..id,N[quem]..' :  ',24,0,16,0,'left',C[quem]); tex('cb'..id,msg,24+getProperty('ca'..id..'.width')-4,0,16,0,'left') end
  while #linhas>6 do local v=table.remove(linhas,1); removeLuaText('ca'..v,true); removeLuaText('cb'..v,true) end
  for i,v in ipairs(linhas) do local y=base+8+(6-#linhas+i-1)*23; setProperty('ca'..v..'.y',y); setProperty('cb'..v..'.y',y) end
end
function avisa(s,d) aviso.txt=s; aviso.ate=getSongPosition()+(d or 3)*1000; setTextString('hint',s) end
LVI={}
function lista(k,vivo)
  LVI[k]=vivo
  setProperty('pl_'..k..'.alpha',vivo and 1 or .35); setProperty('ps_'..k..'.alpha',vivo and 1 or .35)
end
-- ================= setas / palavras apodrecendo
local SK={[0]='blocos','rachados','corrompidos','mente'}
local ouro=false
local function pele(n)
  estagio=n
  for i=0,7 do setPropertyFromGroup('strumLineNotes',i,'texture','noteSkins/'..SK[n]) end
  local lg=(L=='pt' or L=='es') and L or 'en'
  for i,r in ipairs({'sick','good','bad','shit'}) do setPropertyFromGroup('ratingsData',i-1,'image','notas/'..lg..'/'..n..'_'..r) end
end
function setasDe(n) for i=0,7 do setPropertyFromGroup('strumLineNotes',i,'texture','noteSkins/'..SK[n]) end end
local function notasDesde(passo,n)
  local ms=passo*stepCrochet
  for i=0,getProperty('unspawnNotes.length')-1 do if getPropertyFromGroup('unspawnNotes',i,'strumTime')>=ms-5 then setPropertyFromGroup('unspawnNotes',i,'texture','noteSkins/'..SK[n]) end end
end
-- ================= camera
function mira(x,y,z,corte)
  local mx,my=640/z+26,360/z+22; x=mx>1280 and 1280 or math.max(mx,math.min(2560-mx,x)); y=my>720 and 720 or math.max(my,math.min(1440-my,y))
  alvo={x=x,y=y,z=z}; setProperty('isCameraOnForcedPos',true); setProperty('camFollow.x',x); setProperty('camFollow.y',y); setProperty('defaultCamZoom',z)
  if corte then callMethod('camGame.snapToTarget',{}); setProperty('camGame.zoom',z) end
end
espT=-99999
local fq,ft=nil,-9999
local function olhaPra(q) local f=foco[q]; if not f then return end
  local p=getSongPosition(); if q~=fq and p>ft and p-ft<1150 then return end -- nao fica indo e voltando a cada nota
  if q~=fq then fq=q; ft=p end; mira(f[1],f[2],f[3]) end
local function corr(v) if hscript then runHaxeFunction('corr',{v}) end end
-- ================= inicio
-- o bicho vira a pessoa por inteiro: igualzinha, depois com defeito, depois volta (em compassos)
VIRA={voice={{p='stephani-virou',nt='Steph',som='steph',a=17.6,b=20,c=22,volta='sub2'},{p='rafael-virou',nt='Raf',som='raf',a=27.6,b=31.4,c=34,volta='sub2'}},
 delete={{p='estevao-virou',nt='',a=24,b=31,c=38,volta='sub3'}}}
VR=nil
function viraPassa()
  for _,v in ipairs(VIRA[S] or {}) do if v.tem then
    if not v.f and curStep>=v.a*16 and curStep<v.c*16 then
      v.f=1; VR=v; triggerEvent('Change Character','dad',v.p); setProperty('dad.idleSuffix',''); cameraFlash('other',v.som and '50FF2010' or 'B0FFFFFF',.3); cameraShake('game',.012,.35); if hscript then runHaxeFunction('pancada',{1.5}) end; playSound('subst_golpe',.6)
      if v.som then setProperty(v.som..'.visible',false); playAnim('dad','vira',true); setProperty('dad.specialAnim',true) end
      v.foco=foco.dad; foco.dad={980,800,S=='delete' and .56 or .62}; olhaPra('dad')
    elseif v.f==1 and curStep>=v.b*16 then
      v.f=2; setProperty('dad.idleSuffix','-ruim'); playAnim('dad','quebra',true); setProperty('dad.specialAnim',true); cameraShake('game',.006,.5); if hscript then runHaxeFunction('pancada',{.9}) end; playSound('subst_bloco',.9); if not (MT and MT.on) then doTweenAlpha('vq1','verm',.22,.12); runTimer('vq',.2) end
    elseif v.f==2 and curStep>=v.c*16 then
      v.f=3; VR=nil; triggerEvent('Change Character','dad',v.volta); setProperty('dad.idleSuffix',''); if v.som then setProperty(v.som..'.visible',true) end; if S~='delete' or not MT.tem then cameraFlash('other','90FF1000',.35) end; cameraShake('game',.018,.4); if hscript then runHaxeFunction('pancada',{1.7}) end; foco.dad=v.foco; olhaPra('dad')
    end
  end end
end
function onCreate()
  S=SONGS[songName]; if not S then return end
  setPropertyFromClass('flixel.FlxG','mouse.visible',false)
  local op=getModSetting('language'); local mp={['English']='en',['Português']='pt',['Español']='es',['Français']='fr',['Deutsch']='de',['Italiano']='it',['Русский']='ru'}
  L=mp[op] or 'en'
  setPropertyFromClass('openfl.Lib','application.window.title','SUBSTITUTE - '..songName)
  if S=='recon' then addCharacterToList('sub1','dad'); addCharacterToList('estevao-medo','boyfriend') end
  if S=='match' then addCharacterToList('rafael-falso','dad') end
  if S=='delete' then
    OMB=checkFileExists('images/characters/sub3-ombro.png') and checkFileExists('images/characters/estevao-ombro.png') and checkFileExists('images/subst/ombro.png')
    if OMB then addCharacterToList('estevao-ombro','boyfriend'); addCharacterToList('sub3-ombro','dad') else addCharacterToList('estevao-martelo','boyfriend') end
  end
  menteCarrega(); if S=='delete' then for _,k in ipairs({'subst_queda','subst_volta','subst_ponte','subst_vidro','subst_trinca'}) do precacheSound(k) end end
  for _,v in ipairs(VIRA[S] or {}) do v.tem=checkFileExists('images/characters/'..v.p..'.png'); if v.tem then addCharacterToList(v.p,'dad') end end
end
emVideo=false
function leve(b) emVideo=b; setProperty('camGame.visible',not b); setProperty('camHUD.visible',not b); for _,k in ipairs({'chia','vinv','vin'}) do if luaSpriteExists(k) then setProperty(k..'.visible',not b) end end end
function onCreatePost()
  if not S then return end
  montaHUD()
  setProperty('camZoomingMult',.55); setProperty('showComboNum',false); setProperty('showCombo',false)
  runHaxeCode([[ function acerto(y){ var g=game.comboGroup; var i=g.members.length-1; while(i>=0 && g.members[i]==null) i--; if(i>=0){ var r=g.members[i]; r.scale.set(r.scale.x*.80,r.scale.y*.80); r.updateHitbox(); r.x=(getVar('acx')==null?640:getVar('acx'))-r.width/2; r.y=y; for(j in 0...i){ var o=g.members[j]; if(o!=null) o.visible=false; } } } ]])
  tex('cmb','',540,downscroll and 470 or 268,22,200,'center','FFE27A')
  cheio('preto','000000',0); cheio('verm','FF0000',0,'hud')
  makeLuaSprite('vin','subst/vinheta',0,0); scaleObject('vin',2,2); setObjectCamera('vin','hud'); setProperty('vin.alpha',S=='match' and 0 or (S=='leave' and .35 or .38)); addLuaSprite('vin',false); setObjectOrder('vin',0)
  makeLuaSprite('vinv','subst/vinheta_v',0,0); scaleObject('vinv',2,2); setObjectCamera('vinv','other'); setProperty('vinv.alpha',0); addLuaSprite('vinv',false)
  if not lowQuality then makeAnimatedLuaSprite('chia','subst/chiado',0,0); addAnimationByPrefix('chia','a','chia',24,true); setGraphicSize('chia',1280,720); setObjectCamera('chia','other'); setBlendMode('chia','add'); setProperty('chia.alpha',S=='match' and 0 or .02); addLuaSprite('chia',false) end
  if shadersEnabled then
    runHaxeCode([[
      var s=game.createRuntimeShader('corrupt'); var f=new ShaderFilter(s); var lig=false; var a=0.0; var alvo=0.0; var tm=0.0;
      s.setFloat('amt',0); s.setFloat('tm',0);
      function corr(v){alvo=v;}
      function pancada(v){a=v;}
      function passo(e){tm+=e; a+=(alvo-a)*Math.min(1,e*6); if(a>.012){ s.setFloat('amt',a); s.setFloat('tm',tm); if(!lig){ lig=true; game.camGame.filters=[f]; } } else if(lig){ lig=false; game.camGame.filters=[]; }}
    ]]); hscript=true
  end
  for i=0,getProperty('unspawnNotes.length')-1 do
    if getPropertyFromGroup('unspawnNotes',i,'noteType')=='Pulso' then setPropertyFromGroup('unspawnNotes',i,'noAnimation',true); setPropertyFromGroup('unspawnNotes',i,'noMissAnimation',true) end
    if getPropertyFromGroup('unspawnNotes',i,'mustPress') then if not getPropertyFromGroup('unspawnNotes',i,'isSustainNote') then total=total+1 end
    else local tp=getPropertyFromGroup('unspawnNotes',i,'noteType'); if tp=='Steph' or tp=='Kaua' or tp=='Raf' then setPropertyFromGroup('unspawnNotes',i,'noAnimation',true) end end
  end
  initSaveData('substitute'); if getDataFromSave('substitute','usa_ouro',false)==true then ouro=true; SK[0]='ouro' elseif getDataFromSave('substitute','usa_vidro',false)==true then ouro=true; SK[0]='mente' end
  if S=='match' then
    if ouro then notasDesde(0,0) end
    extra('steph','stephani','dadGroup'); extra('kaua','kaua','dadGroup')
    foco={dad={1060,888,.66},bf={1390,880,.635},steph={900,905,.68},kaua={820,905,.68}}; mira(1280,815,.58,true); icoOp('rafael'); pele(0)
    chat('raf',t('m1')); 
  elseif S=='recon' then
    extra('steph','stephani','dadGroup'); extra('kaua','kaua','dadGroup')
    makeAnimatedLuaSprite('casa','subst/casa',920,431); addAnimationByPrefix('casa','a','casa',24,false); playAnim('casa','a',true); setProperty('casa.animation.curAnim.paused',true); setProperty('casa.animation.curAnim.curFrame',23); scaleObject('casa',1.25,1.25); setProperty('casa.color',getColorFromHex('B8B0C8')); addLuaSprite('casa',false); setObjectOrder('casa',getObjectOrder('praca')+1)
    foco={dad={1060,905,.68},bf={1500,910,.70}}; mira(1280,836,.60,true); icoOp('falso'); pele(0); if ouro then notasDesde(0,0) end; notasDesde(28*16,1); notasDesde(44*16,2); setProperty('vin.alpha',.3)
  elseif S=='leave' then
    extra('steph','stephani-esc','boyfriendGroup'); extra('kaua','kaua-esc','boyfriendGroup')
    foco={dad={1230,690,.54},bf={1360,850,.585},steph={1420,850,.585},kaua={1200,850,.585}}; mira(1280,780,.54,true); icoOp('sub'); pele(1); notasDesde(0,1); lista('raf',false)
  elseif S=='servers' then
    extra('kaua','kaua-corre','boyfriendGroup')
    foco={dad={1280,700,.52},bf={1300,770,.505},kaua={1250,770,.515}}; mira(1280,740,.505,true); icoOp('sub'); pele(1); notasDesde(0,1); notasDesde(48*16,2); lista('raf',false); lista('ste',false)
  elseif S=='voice' then
    extra('raf','rafael-fio','dadGroup'); extra('steph','stephani-fio','dadGroup'); extra('kaua','kaua-arena','boyfriendGroup')
    foco={dad={980,740,.56},bf={1720,820,.62},kaua={1860,820,.62},steph={1500,760,.64},raf={760,760,.62}}; mira(1280,720,.52,true); pele(1); notasDesde(0,1); lista('raf',false); lista('ste',false)
  elseif S=='hold' then
    foco={dad={1080,740,.57},bf={1640,820,.62}}; mira(1280,720,.52,true); pele(1); notasDesde(0,1); notasDesde(32*16,2); lista('raf',false); lista('ste',false)
  elseif S=='delete' then
    foco={dad={1280,700,.505},bf={1290,760,.53}}; mira(1280,720,.505,true); pele(2); notasDesde(0,2); if MT.tem then notasDesde(MT.a,3); notasDesde(MT.b,2) end; for _,k in ipairs({'raf','ste','kau'}) do lista(k,false) end
  end
  if SEM2[S] then setProperty('verm.alpha',.05) end
  runHaxeCode([[ function ritmo(c){ if(c==null||c.animation==null) return; var a=c.animation.getByName('idle'); if(a==null||a.numFrames<12||a.numFrames>20) return; a.frameRate=Math.max(11,Math.min(24,a.numFrames/(Conductor.crochet*.002))); }
    ritmo(game.boyfriend); ritmo(game.dad); ritmo(getVar('steph')); ritmo(getVar('raf')); ritmo(getVar('kaua')); ]])
  setProperty('cameraSpeed',1.4); montaVez(); if S=='match' then obraPrepara(); obra.passo=(43.2*4-9)/24*crochet; obra.prox=9*crochet; end; trioPrepara(); direcaoPrepara(); DZ.pronto=true; pronto=true
  for i=0,getProperty('eventNotes.length')-1 do if getPropertyFromGroup('eventNotes',i,'event')=='Olha' then prox[#prox+1]=getPropertyFromGroup('eventNotes',i,'strumTime') end end
end
function onCountdownStarted() if S and pronto then pele(estagio or 0) end; if S and viuCena then viuCena=false; setProperty('camHUD.alpha',0); doTweenAlpha('hudin','camHUD',1,1.1,'quadIn') end end
local viuIA=false
viuCena=false
local CV={match='subst_1',recon='subst_2',leave='subst_3',servers='subst_4',voice='subst_6',hold='subst_7',delete='subst_8'}
local iaT=0
function onStartCountdown()
  if not S or not isStoryMode then return end
  initSaveData('substitute'); local vista=getDataFromSave('substitute','cena','')
  if false then -- aviso de IA retirado a pedido do Rafael
    viuIA=true; iaT=8; cheio('ia','0A0A0C',1); tex('ia1',t('ai1'),140,210,44,1000,'center','F5CD30'); tex('ia2',t('ai2'),140,310,27,1000,'center'); tex('ia3',t('ai3'),140,500,20,1000,'center','9A9AA2'); for _,k in ipairs({'ia1','ia2','ia3'}) do setObjectCamera(k,'other') end
    return Function_Stop
  end
  if CV[S] and iaT<=0 and vista~=S then
    viuCena=true; setDataFromSave('substitute','cena',S); flushSaveData('substitute'); if checkFileExists('videos/'..CV[S]..'.mp4') then for _,k in ipairs({'ia','ia1','ia2','ia3'}) do setProperty(k..'.visible',false) end; leve(true); startVideo(CV[S],true); callOnLuas('legendaVideo',{CV[S]}); return Function_Stop end
  end
  if emVideo then leve(false) end
end
local function tchauIA() iaT=0; for _,k in ipairs({'ia1','ia2','ia3'}) do doTweenAlpha(k..'z',k,0,.4) end; doTweenAlpha('iaz','ia',0,.7); startCountdown() end
-- nome de quem canta aparece antes; quando e so do jogador, as setas do outro somem
local vez={}
local vi=1
local trioA=0
local quemA=nil
local opA=1
function montaVez()
  for i=0,getProperty('unspawnNotes.length')-1 do if not getPropertyFromGroup('unspawnNotes',i,'mustPress') and not getPropertyFromGroup('unspawnNotes',i,'isSustainNote') then vez[#vez+1]={getPropertyFromGroup('unspawnNotes',i,'strumTime'),getPropertyFromGroup('unspawnNotes',i,'noteType') or ''} end end
  makeLuaSprite('pista','subst/pista',middlescroll and 370 or 690,0); setObjectCamera('pista','hud'); setProperty('pista.alpha',0); addLuaSprite('pista',false); setObjectOrder('pista',0)
  tex('quem','',middlescroll and -30 or 92,downscroll and 540 or 168,28,448,'center'); setTextFont('quem','bungee.ttf'); setTextBorder('quem',3,'000000')
end
local function nomeDe(tp) if tp=='Steph' then return N.ste,'4FB0FF' elseif tp=='Kaua' then return N.kau,'F5CD30' elseif tp=='Raf' then return N.raf,'FF6A50' elseif S=='match' then return N.raf,'FF6A50' elseif S=='recon' and estagio==0 then return N.raf,'FF6A50' end return '? ? ?','FF5A44' end
function atualizaVez(e)
  local p=getSongPosition(); while vez[vi] and vez[vi][1]<p-250 do vi=vi+1 end
  local v=vez[vi]; local perto=v and v[1]<p+1900
  if perto then local n,c=nomeDe(v[2]); local j=vi+1; while vez[j] and vez[j][1]<v[1]+300 do if vez[j][2]~=v[2] then n='ALL'; c='FFFFFF' end; j=j+1 end
    if n~=quemA then quemA=n; setTextString('quem',n); setTextColor('quem',c); scaleObject('quem',1.35,1.35,false); doTweenX('qx','quem.scale',1,.3,'backOut'); doTweenY('qy','quem.scale',1,.3,'backOut') end
  else quemA=nil end
  ME=(ME or 0)+((LG=='meio' and 1 or 0)-(ME or 0))*math.min(1,e*6); local al=perto and 1 or 0; opA=opA+(al-opA)*math.min(1,e*7); setProperty('quem.alpha',(1-ME)*opA*(1-((trio and not trio.cab and quemA==N.kau) and trioA or (trio and trio.cab and trioA or 0))))
  local mx=not getPropertyFromClass('backend.ClientPrefs','data.opponentStrums') and 0 or (middlescroll and .35 or 1)
  for i=0,3 do setPropertyFromGroup('opponentStrums',i,'alpha',(1-ME)*(.10+.90*opA)*mx*(1-((trio and (trio.cab or quemA==N.kau)) and trioA*.95 or 0))) end
  setProperty('pista.alpha',(MT.on or DZ.solo>0 and DZ.corS=='FFFFFF') and .14 or S=='servers' and .50 or (estagio==2 and .42 or (S=='match' and 0 or .22)))
end
-- ================= obra: quem nao esta cantando pega um bloco e joga na casa
obra={n=0,fila={},notas={}}
local MAO={dad={932,'FF5A48',1},steph={710,'FFD23A',1},kaua={496,'5BC25B',1},bf={1694,'3E8CFF',-1}}
function obraPrepara()
  for k in pairs(MAO) do obra.notas[k]={} end
  for i=0,getProperty('unspawnNotes.length')-1 do local tp=getPropertyFromGroup('unspawnNotes',i,'noteType'); local k=getPropertyFromGroup('unspawnNotes',i,'mustPress') and 'bf' or (tp=='Steph' and 'steph' or (tp=='Kaua' and 'kaua' or 'dad')); table.insert(obra.notas[k],{getPropertyFromGroup('unspawnNotes',i,'strumTime'),getPropertyFromGroup('unspawnNotes',i,'sustainLength') or 0}) end
end
function folga(k,p) local f=99999; for _,n in ipairs(obra.notas[k]) do if n[1]+n[2]>p-260 then f=n[1]-p; break end end; return f end
local function obraTenta(p)
  if obra.n>=24 or p<obra.prox then return end
  local cand={}; for _,k in ipairs({'steph','kaua','bf','dad'}) do if folga(k,p)>1080 and (obra.ult or {})[k]~=obra.n-1 and p>((obra.oc or {})[k] or 0) then cand[#cand+1]=k end end
  if #cand==0 then return end
  local k=cand[1]; local mais=1e9; for _,c in ipairs(cand) do local v=(obra.q or {})[c] or 0; if v<mais then mais=v; k=c end end -- todos trabalham igual
  obra.q=obra.q or {}; obra.q[k]=(obra.q[k] or 0)+1; obra.oc=obra.oc or {}; obra.oc[k]=p+1150; obra.ult=obra.ult or {}; obra.ult[k]=obra.n
  local tag=({bf='boyfriend'})[k] or k; if k=='bf' or k=='dad' then playAnim(tag,'constroi',true) else anim(k,'constroi') end; setProperty(tag..'.specialAnim',true)
  obra.n=obra.n+1; obra.fila[#obra.fila+1]={t=p+570,k=k,i=obra.n}; obra.prox=obra.prox+obra.passo
end
local function obraAnda(p)
  for j=#obra.fila,1,-1 do local b=obra.fila[j]
    if not b.vai and p>=b.t then b.vai=true; local m=MAO[b.k]; b.x0=m[1]+m[3]*62; b.y0=905; b.x1=1280+math.random(-150,150); b.y1=1040-b.i*21; b.g='blc'..b.i; makeAnimatedLuaSprite(b.g,'subst/blocogira',b.x0-90,b.y0-90); addAnimationByPrefix(b.g,'a','gira',30,true); playAnim(b.g,'a',true); scaleObject(b.g,.62,.62,false); setProperty(b.g..'.color',getColorFromHex(m[2])); addLuaSprite(b.g,false); setObjectOrder(b.g,getObjectOrder('casa')+1) end
    if b.vai then local u=math.min(1,(p-b.t)/520); setProperty(b.g..'.x',b.x0+(b.x1-b.x0)*u-90); setProperty(b.g..'.y',b.y0+(b.y1-b.y0)*u-260*4*u*(1-u)-90)
      if u>=1 then removeLuaSprite(b.g,true); table.remove(obra.fila,j); setProperty('casa.visible',true); setProperty('casa.animation.curAnim.curFrame',math.min(23,b.i-1)); playSound('subst_bloco',.45); scaleObject('casa',1.25*1.025,1.25*.965,false); doTweenX('casx','casa.scale',1.25,.22,'backOut'); doTweenY('casy','casa.scale',1.25,.22,'backOut') end end
  end
end
-- ================= setas extras. match: 4 setas transparentes em cima da cabeca de cada um. servers: o Kaua ganha 4 setas so dele, no meio da tela
trio=nil
local QUEMC={{'kaua','F5CD30'},{'steph','4FB0FF'},{'dad','FF6A50'}}
CABT={kaua={idle={521,727,530,731,534,729,532,723,526,717,519,714,514,715,513,719,516,723,518,727,519,728,515,725,507,718,497,710,489,705,485,704,484,706,489,710,497,715,509,721},singLEFT={485,727,446,734,429,740,432,742,445,741,460,739,472,737,476,735,474,735,469,734,463,735,459,735},singDOWN={561,766,601,812,620,840,618,845,605,837,590,824,580,814,577,808,579,808,584,810,588,814,590,816},singUP={502,717,475,712,451,716,437,722,433,724,436,724,442,723,447,722,451,721,452,720,451,720,450,720},singRIGHT={534,747,536,772,531,790,527,795,529,790,532,783,533,777,534,774,534,774,534,775,533,777,533,778},hey={521,727,514,725,505,719,499,713,497,708,496,707,495,707,492,709,488,712,484,716,482,716,482,716,485,716,488,717,492,717,494,717,492,716,488,715,482,712,476,706,471,703,469,702,470,703,472,705,477,708,484,711},constroi={521,727,558,780,577,819,585,841,588,850,588,851,593,859,565,800,494,714,463,698,457,697,462,698,468,700,463,702,456,705,460,704,490,699,542,724,536,728,533,731,532,732,532,732,531,731,530,731,529,730,527,729,525,728,523,728,521,727,521,727},},steph={idle={723,769,723,767,724,764,725,761,727,758,730,758,733,759,736,762,736,765,735,768,732,768,727,767,723,764,720,760,718,758,718,757,719,759,720,762,721,765,722,768},singLEFT={707,768,695,770,698,770,708,770,718,770,724,771,727,771,726,771,723,770,719,770,715,769,713,769},singDOWN={751,793,770,824,768,847,757,857,745,856,736,848,732,841,732,835,735,833,740,833,743,834,744,836},singUP={721,752,712,735,697,726,685,725,678,729,676,734,678,737,681,739,685,740,687,739,687,737,687,736},singRIGHT={729,782,719,799,700,814,686,822,681,823,682,819,685,815,688,811,691,810,693,809,693,810,693,810},hey={723,769,712,766,702,762,696,757,694,754,696,751,699,750,702,751,705,753,706,756,707,756,708,756,708,757,709,758,709,759,709,761,708,762,706,763,704,762,703,757,702,753,703,750,706,750,709,752,711,755,715,760},constroi={723,769,766,821,791,864,802,888,806,897,807,898,811,905,784,851,715,771,684,754,678,752,683,754,689,756,683,758,676,761,681,759,711,756,765,779,759,784,756,787,755,788,755,788,754,787,751,784,746,780,740,777,734,773,728,771,724,769,723,769},},dad={idle={948,771,943,768,936,760,929,750,926,743,927,741,932,745,938,753,944,762,947,769,946,772,943,768,939,759,936,749,936,742,939,739,943,743,947,751,951,761,951,769},singLEFT={926,769,887,775,857,782,847,785,851,785,862,782,875,780,883,778,885,777,884,778,880,778,876,779},singDOWN={982,812,1006,868,1012,906,1007,918,999,909,990,892,985,879,985,872,987,871,990,873,993,877,994,880},singUP={935,745,916,716,901,699,893,695,892,698,896,705,900,711,904,715,906,717,906,716,905,714,903,713},singRIGHT={971,792,977,819,967,838,958,845,954,843,955,836,957,830,958,826,960,825,961,826,961,828,961,829},hey={948,771,934,767,919,761,909,753,905,746,905,740,907,737,909,737,911,739,913,744,915,746,918,750,921,755,925,759,927,762,928,763,927,763,924,760,921,755,919,745,919,738,922,733,927,732,933,735,938,741,943,750},constroi={948,771,997,822,1025,862,1038,884,1042,892,1042,894,1048,901,1015,844,928,758,889,741,881,739,888,741,896,743,889,745,880,748,886,746,924,743,994,768,986,773,982,775,981,776,980,776,979,776,976,775,971,774,965,773,959,772,954,772,950,771,948,771},},} -- topo da cabeca em cada quadro de cada animacao (x,y do mundo)
local CP={}
local function cabeca(c,e) local k=QUEMC[c][1]; local T_=CABT[k][tostring(getProperty(k..'.animation.curAnim.name'))] or CABT[k].idle; local f=math.max(0,math.min(#T_/2-1,getProperty(k..'.animation.curAnim.curFrame') or 0)); local x,y=T_[f*2+1],T_[f*2+2]; local v=CP[c] or {x,y}; local m=math.min(1,e*22); v[1]=v[1]+(x-v[1])*m; v[2]=v[2]+(y-v[2])*m; CP[c]=v; return v[1],v[2] end
function trioPrepara()
  if (S~='match' and S~='servers') or not getPropertyFromClass('backend.ClientPrefs','data.opponentStrums') then return end
  if S=='servers' and middlescroll then return end
  local m=S=='servers'; trio={lit={},cab=not m,ini=m and 1 or 1,fim=m and 1 or 3,sw=m and 47 or 31,al=m and 1 or .62}
  if m then trio.a=30*16*stepCrochet; trio.b=69*16*stepCrochet else trio.a=28*16*stepCrochet; trio.b=32*16*stepCrochet end
  for c=trio.ini,trio.fim do
    for d=0,3 do local g='tr'..c..d; makeAnimatedLuaSprite(g,'noteSkins/'..(m and SK[1] or SK[0]),0,0); addAnimationByPrefix(g,'e',({[0]='arrowLEFT','arrowDOWN','arrowUP','arrowRIGHT'})[d],24,false); addAnimationByPrefix(g,'c',({[0]='left confirm','down confirm','up confirm','right confirm'})[d],24,false); playAnim(g,'e',true); scaleObject(g,.7*trio.sw/112,.7*trio.sw/112); setObjectCamera(g,'hud'); setProperty(g..'.alpha',0); addLuaSprite(g,false); trio[g]={0,0} end
    tex('trn'..c,({N.kau,N.ste,N.raf})[c],0,0,m and 20 or 13,240,'center',QUEMC[c][2]); setTextFont('trn'..c,'bungee.ttf'); setTextBorder('trn'..c,2.5,'000000'); setProperty('trn'..c..'.alpha',0) end
  runHaxeCode([[ var tsw=sw; var tcab=cab; function trNotas(cx0,cy0,cx1,cy1,cx2,cy2,al,vel){ var X=[cx0,cx1,cx2]; var Y=[cy0,cy1,cy2]; var p=Conductor.songPosition;
      for(n in game.notes){ if(n.mustPress||!n.extraData.exists('trio')) continue; var c=n.extraData.get('trio'); n.x=X[c]+(n.noteData-1.5)*(tsw+2)-n.width/2; var d=(n.strumTime-p)*0.45*vel*(tsw/112.0+0.25);
        if(tcab){ n.visible=false; n.alpha=0; } else n.alpha=al*(n.isSustainNote?0.6:1); } }
    for(n in game.unspawnNotes){ if(!n.mustPress && n.strumTime>=a-5 && n.strumTime<b && (cab || n.noteType=='Kaua')){ var c=n.noteType=='Steph'?1:(n.noteType=='Kaua'?0:2); var r=sw/112.0; n.copyX=false; n.copyAlpha=false; if(cab){ n.copyY=false; n.visible=false; } n.scale.x*=r; if(!n.isSustainNote||cab) n.scale.y*=(n.isSustainNote?(r+0.25):r); n.updateHitbox(); n.offsetY=n.isSustainNote?0:(112-sw)/2; n.alpha=0; n.extraData.set('trio',c); } } ]],{a=trio.a,b=trio.b,sw=trio.sw,cab=trio.cab})
end
local function trioLimpa() for c=trio.ini,trio.fim do for d=0,3 do removeLuaSprite('tr'..c..d,true) end; removeLuaText('trn'..c,true) end; trio=nil; trioA=0 end
local kz={{30.6,36},{57.2,69}} -- quando o Kaua canta na corrida
local function trioAnda(p,e)
  if not trio then return end
  local on; if trio.cab then on=p>trio.a-beatMs() and p<trio.b-20 else on=false; for _,k in ipairs(kz) do if p>k[1]*16*stepCrochet and p<k[2]*16*stepCrochet then on=true end end end
  trioA=trioA+((on and 1 or 0)-trioA)*math.min(1,e*9)
  if p>trio.b+800 then trioLimpa(); return end
  trio.fa=trio.fa or {0,0,0}; local P={0,0,0,0,0,0}; local z,sx,sy=getProperty('camGame.zoom'),getProperty('camGame.scroll.x'),getProperty('camGame.scroll.y')
  for c=trio.ini,trio.fim do local x,y
    if trio.cab then local wx,wy=cabeca(c,e); x=(wx-sx-640)*z+640; y=(wy-sy-360)*z+360-trio.sw*.55 else x=640; y=(downscroll and 570 or 50)+56 end
    P[c*2-1]=x; P[c*2]=y
    local fa=trioA; if trio.cab then local canta=folga(QUEMC[c][1],p)<520 or p-((trio.ul or {})[c] or -9999)<420; trio.fa[c]=trio.fa[c]+((canta and 1 or 0)-trio.fa[c])*math.min(1,e*(canta and 14 or 5)); fa=trioA*trio.fa[c] end
    setProperty('trn'..c..'.x',x-120); setProperty('trn'..c..'.y',trio.cab and y-trio.sw*.5-22 or (downscroll and y-trio.sw*.5-30 or y+trio.sw*.5+6)); setProperty('trn'..c..'.alpha',fa)
    for d=0,3 do local g='tr'..c..d; if trio.lit[g] and p>trio.lit[g] then trio.lit[g]=nil; playAnim(g,'e',true) end; setProperty(g..'.alpha',fa*(trio.lit[g] and 1 or trio.al)); updateHitbox(g); trio[g][1]=x+(d-1.5)*(trio.sw+2); trio[g][2]=y; setProperty(g..'.x',trio[g][1]-getProperty(g..'.width')/2); local pu=trio.cab and trio.lit[g] and 5 or 0; setProperty(g..'.y',y-pu-getProperty(g..'.height')/2) end end
  runHaxeFunction('trNotas',{P[1],P[2],P[3],P[4],P[5],P[6],trio.cab and trioA*.9 or trioA,getProperty('songSpeed') or scrollSpeed or 2.5})
end
function beatMs() return crochet end
function onSongStart() if S then jogou=true; if S=='servers' then mira(1280,720,.505) end end end
function onMoveCamera() if S then mira(alvo.x,alvo.y,alvo.z) end end
-- ================= notas
local DIR={[0]='singLEFT','singDOWN','singUP','singRIGHT'}
-- segurar a tecla sem nota nao pode deixar ele congelado na pose de canto
ultBF=0
function soltaPose()
  if getProperty('boyfriend.specialAnim') or getSongPosition()-ultBF<stepCrochet*4.6 then return end
  local a=tostring(getProperty('boyfriend.animation.curAnim.name')); if string.sub(a,1,4)=='sing' and getProperty('boyfriend.animation.curAnim.finished') then callMethod('boyfriend.dance',{}); setProperty('boyfriend.holdTimer',0) end
end
function goodNoteHit(id,d,tp,sus)
  ultBF=getSongPosition()
  if not S then return end
  encaixa('boyfriend',sus); if not sus then direcaoNota('boyfriend'); menteNota('boyfriend') end
  if not sus then hits=hits+1; runHaxeFunction('acerto',{S=='servers' and (downscroll and 60 or 600) or (downscroll and 400 or 176)}); setTextString('cmb',combo>4 and ('x'..combo) or ''); scaleObject('cmb',1.25,1.25,false); doTweenX('cmbx','cmb.scale',1,.15); doTweenY('cmby','cmb.scale',1,.15)
-- (a casa cresce pelos blocos que os amigos jogam: ver obra)
  end
  if S~='servers' and curStep>8 and not cenaPresa then olhaPra('bf') end
end
function opponentNoteHit(id,d,tp,sus)
  if not S then return end
  local q='dad'
  if VR and tp==VR.nt then playAnim('dad',DIR[d]..(VR.f==2 and '-ruim' or ''),true); setProperty('dad.specialAnim',false); setProperty('dad.holdTimer',0)
  elseif tp=='Steph' then q='steph'; if not (S=='leave' and getSongPosition()>=84600) then anim('steph',DIR[d],sus) end elseif tp=='Raf' then q='raf'; anim('raf',DIR[d],sus) elseif tp=='Kaua' and S=='hold' then playAnim('dad',DIR[d]..'-kaua',true); setProperty('dad.holdTimer',0) elseif tp=='Kaua' then q='kaua'; anim('kaua',DIR[d],sus) end
  if q=='dad' then encaixa('dad',sus) end; if not sus then direcaoNota(q); menteNota(q) end
  if trio and trioA>.3 and (trio.cab or q=='kaua') then local g='tr'..(({dad=3,steph=2,kaua=1})[q])..d; playAnim(g,'c',true); trio.ul=trio.ul or {}; trio.ul[({dad=3,steph=2,kaua=1})[q]]=getSongPosition(); trio.lit[g]=getSongPosition()+(sus and 170 or 150) end
  if not cenaPresa and not (trio and trio.cab and trioA>.3) then olhaPra(q) end
  if S=='match' and q~=ultQ then ultQ=q; icoOp(({dad='rafael',steph='stephani',kaua='kaua'})[q]) end
  if q=='dad' and estagio>0 and (S=='recon' or S=='servers' or S=='leave' or (SEM2[S] and tp~='Kaua')) then
    -- o jogo inteiro sente quando ele canta
    treme=S=='leave' and .003 or (estagio==2 and .011 or .007); cameraShake('game',treme,.12); if S~='leave' then cameraShake('hud',treme*.45,.10) end
    if hscript then runHaxeFunction('pancada',{estagio==2 and 1.0 or .6}) end
    if getHealth()>.35 and not sus and S~='leave' then setHealth(getHealth()-(estagio==2 and .016 or .011)) end
  end
end
function noteMiss(id,d,tp,sus) ultBF=getSongPosition(); if S then setTextString('cmb','') end; if S and not sus then piscar=.45; cameraShake('hud',.004,.08); if S=='leave' then setProperty('vinv.alpha',.5) end end end
-- ================= ataque / esconder
-- tecla de espaco: amarelo = prepare, verde = agora/segurando, vermelho = falta segurar, branco = pode soltar
TY=downscroll and 330 or 400
TX=middlescroll and 30 or 180
prox={}
function teclaSai() for _,k in ipairs({'tk0','tk1','tk_a','tk_b','tk_f'}) do tira(k) end; removeLuaText('tk_t',true); removeLuaText('tk_k',true) end
function teclaFaz(s,c)
  teclaSai()
  img('tk0','subst/tecla0',TX,TY,'other'); img('tk1','subst/tecla1',TX,TY,'other'); setProperty('tk1.visible',false)
  img('tk_a','subst/anel',TX-10,TY-10,'other'); setProperty('tk_a.visible',false)
  makeLuaSprite('tk_f',nil,TX+4,TY+116); makeGraphic('tk_f',332,20,'000000'); setObjectCamera('tk_f','other'); addLuaSprite('tk_f',true); setProperty('tk_f.visible',false)
  makeLuaSprite('tk_b',nil,TX+7,TY+119); makeGraphic('tk_b',326,14,'FFFFFF'); setObjectCamera('tk_b','other'); addLuaSprite('tk_b',true); setProperty('tk_b.visible',false)
  tex('tk_k',t('dodge'),TX,TY+26,34,340,'center','202024'); setTextBorder('tk_k',0,'0'); setObjectCamera('tk_k','other')
  tex('tk_t',s,TX-170,TY-84,30,680,'center',c); setTextBorder('tk_t',3,'000000'); setObjectCamera('tk_t','other')
end
function teclaTxt(s,c) setTextString('tk_t',s); setTextColor('tk_t',c) end
function teclaBaixa(b) setProperty('tk0.visible',not b); setProperty('tk1.visible',b); setProperty('tk_k.y',TY+(b and 40 or 26)); setProperty('tk_f.visible',getProperty('tk_b.visible')) end
function teclaAnel(f) setProperty('tk_a.visible',f~=nil); if f then local z=1+f*.4; scaleObject('tk_a',z,z,false); setProperty('tk_a.color',getColorFromHex(f<.3 and '5CFF5C' or 'FFD23A')) end end
local function ataque(passos,an)
  lugarTecla()
  atk={t=getSongPosition()+passos*stepCrochet,a=an,ok=false,som=false,golpe=false}
  img('perigo','subst/perigo',TX+110,TY-190,'other'); setProperty('perigo.alpha',1); atk.d0=passos*stepCrochet; teclaFaz(t('k5'),'FFD23A')
  playSound('subst_alerta',.8)
end
-- notas dentro do golpe/desvio tocam normal, mas nao cortam a animacao
local function semAnim(jog,ms)
  local lim=getSongPosition()+ms
  for i=0,getProperty('notes.length')-1 do if getPropertyFromGroup('notes',i,'mustPress')==jog and getPropertyFromGroup('notes',i,'strumTime')<lim then setPropertyFromGroup('notes',i,'noAnimation',true) end end
  for i=0,getProperty('unspawnNotes.length')-1 do local t_=getPropertyFromGroup('unspawnNotes',i,'strumTime'); if t_>lim then break end; if getPropertyFromGroup('unspawnNotes',i,'mustPress')==jog then setPropertyFromGroup('unspawnNotes',i,'noAnimation',true) end end
end
local kdT=-99999
function kauaDesvia() if S~='servers' or getSongPosition()-kdT<1500 or not getProperty('kaua.visible') then return end
  kdT=getSongPosition(); for _,g in ipairs({'notes','unspawnNotes'}) do for i=0,getProperty(g..'.length')-1 do local q=getPropertyFromGroup(g,i,'strumTime'); if q>kdT+750 then break end; if getPropertyFromGroup(g,i,'noteType')=='Kaua' then setPropertyFromGroup(g,i,'noAnimation',true) end end end
  anim('kaua','desvia'); setProperty('kaua.specialAnim',true) end
-- a pedra estoura no asfalto: onda, poeira e cacos
local function estoura(x,y)
  makeLuaSprite('onda','subst/onda',x-256,y-70); scaleObject('onda',.3,.3); setProperty('onda.x',x-77); setBlendMode('onda','add'); addLuaSprite('onda',false); setObjectOrder('onda',getObjectOrder('boyfriendGroup')); scaleObject('onda',.3,.3,false); doTweenX('ox','onda.scale',2.1,.38,'quadOut'); doTweenY('oy','onda.scale',2.1,.38,'quadOut'); doTweenAlpha('oa','onda',0,.38,'quadIn')
  for i=1,9 do local g='cac'..i; makeLuaSprite(g,'subst/destroco',x-150,y-115); local z=math.random(16,40)/100; scaleObject(g,z,z,false); addLuaSprite(g,true); local dx=(i-5)*math.random(90,150); local al=math.random(160,420)
    doTweenX(g..'x',g,x-150+dx,.75,'quadOut'); doTweenAngle(g..'a',g,dx*1.6,.75); doTweenY(g..'y',g,y-115-al,.30,'quadOut'); runTimer(g,.30) end
end
local function acerta()
  piscar=.9
  cameraShake('game',.03,.3); cameraFlash('hud','70FF0000',.35); playSound('subst_golpe',.9)
  setHealth(getHealth()-(difficultyName=='Easy' and .45 or (difficultyName=='Normal' and .7 or .9)))
  if S=='recon' then playAnim('boyfriend','dano',true); setProperty('boyfriend.specialAnim',true) else playAnim('boyfriend','singDOWNmiss',true) end
end
local lagT=0
function onUpdate(e)
  if inGameOver then return end
  if CL_on and CL_on(e) then return end
  if not S or (emVideo and not jogou) then return end
  tempo=tempo+e
  if iaT>0 then iaT=iaT-e; if iaT<7.3 and (keyJustPressed('accept') or iaT<=0) then tchauIA() end; return end
  if hscript then runHaxeFunction('passo',{e}) end
  local h=getHealth()
  -- chat so aparece quando alguem fala
  chatV=math.max(0,chatV-e); local ca=math.min(1,chatV/.7)
  setProperty('pchat.alpha',ca*(S=='servers' and 0 or .8)); setProperty('pchat_t.alpha',S=='servers' and 0 or ca); for _,v in ipairs(linhas) do setProperty('ca'..v..'.alpha',ca); setProperty('cb'..v..'.alpha',ca) end
  if jogou then atualizaVez(e); if S=='match' and curStep<46*16 then obraTenta(getSongPosition()); obraAnda(getSongPosition()) end end
  -- conexao
  piscar=math.max(0,(piscar or 0)-e); local pis=piscar>0 and math.floor(tempo*16)%2==0
  mostraT=(mostraT or 0)-e; if mostraT<=0 then mostraT=.08
  local n=math.ceil(h/2*5); local cor=n>=4 and '5CE05C' or (n==3 and 'F5CD30' or (n==2 and 'FF8A20' or 'FF2A1A'))
  for i=1,5 do local f=math.max(0,math.min(1,h/2*5-(i-1))); setProperty('sinal'..i..'.color',getColorFromHex(pis and 'FF2020' or (f>0 and cor or '3A3A40'))); setProperty('sinal'..i..'.alpha',f>0 and (.45+.55*f) or .5) end
  setTextString('conn',t('conn')..'  '..math.min(100,math.floor(h*50+.5))..'%'); setTextColor('conn',pis and 'FF2020' or cor)
  setTextString('ps_est',tostring(score)); 
  if jogou and curBeat~=ubeat then ubeat=curBeat; for _,k in ipairs({'raf','ste','kau'}) do local v=pts and pts[k] or 0; pts=pts or {}; if getProperty('pl_'..k..'.alpha')>.9 then v=v+math.random(0,3)*50; pts[k]=v end; setTextString('ps_'..k,tostring(v or 0)) end end
  end
  -- lag de verdade quando a conexao ta ruim
  if h<.5 and jogou then lagT=lagT-e; if lagT<=0 then lagT=math.random(12,30)/10; setProperty('camGame.scroll.x',getProperty('camGame.scroll.x')+math.random(-22,22)); if hscript then runHaxeFunction('pancada',{.9}) end end end
  if aviso.txt and getSongPosition()>aviso.ate then aviso.txt=nil end
  if not aviso.txt then local r=math.max(0,((tonumber(getProperty('songLength')) or 0)-getSongPosition())/1000); local tx=string.format('%d:%02d',math.floor(r/60),math.floor(r%60))
    if S=='leave' and tempo%7>5.2 then tx=string.format('%d:%02d',math.random(0,9),math.random(10,99)) elseif S=='servers' then tx=math.floor(tempo*2)%2==0 and '0:00' or '-:--' end
    setTextString('hint',jogou and string.format(t('close'),tx) or '') end
  setProperty('vinv.alpha',math.max(getProperty('vinv.alpha')-e*.8,h<.45 and (.45-h)*1.6 or 0))
  -- desvio
  if rolaT then local q=getSongPosition()-rolaT; if q>850 or q<0 then rolaT=nil elseif getProperty('boyfriend.animation.curAnim.name')=='desvia' then if S=='recon' then setProperty('boyfriend.offset.x',-74-170*math.min(1,q/220)*math.min(1,math.max(0,(840-q)/230))) end; local f=math.floor(q/1000*24); if f>getProperty('boyfriend.animation.curAnim.curFrame') then setProperty('boyfriend.animation.curAnim.curFrame',math.min(19,f)) end end end
  if atk then
    local d=atk.t-getSongPosition(); setProperty('perigo.visible',math.floor(d/110)%2==0 or d<200); if not atk.ok then local ja=d<(difficultyName=='Hard' and 300 or 400) and getSongPosition()>(atk.trava or -99999); teclaTxt(ja and t('k6') or t('k5'),ja and '5CFF5C' or 'FFD23A'); teclaAnel(math.max(0,(d-60)/(atk.d0-60))); teclaBaixa(ja and math.floor(tempo*9)%2==0) end
    if d<430 and d>-130 then atk.viu=true end
    if atk.golpe and getProperty('dad.animation.curAnim.name')==atk.a then local f=math.floor((355-d)/1000*30); if f>getProperty('dad.animation.curAnim.curFrame') then setProperty('dad.animation.curAnim.curFrame',math.min(17,f)) end end
    if not atk.golpe and d<355 then atk.golpe=true; semAnim(false,560); playAnim('dad',atk.a,true); setProperty('dad.specialAnim',true); if S=='servers' then img('pedra','subst/destroco',490,200,'game'); setProperty('pedra.x',1130); setProperty('pedra.y',330); scaleObject('pedra',.4,.4,false); setObjectOrder('pedra',getObjectOrder('boyfriendGroup')+1); doTweenX('px','pedra.scale',4.4,.30,'quadIn'); doTweenY('py','pedra.scale',4.4,.30,'quadIn'); doTweenY('pz','pedra',760,.30,'quadIn'); doTweenAngle('pa','pedra',220,.34) end end
    local jan=difficultyName=='Hard' and 300 or 430
    if not atk.ok and not botPlay and d>=jan and d<atk.d0-150 and keyboardJustPressed('SPACE') then atk.trava=getSongPosition()+450; playSound('cancelMenu',.5) end
    if not atk.ok and d<jan and d>-130 and getSongPosition()>(atk.trava or -99999) and (keyboardJustPressed('SPACE') or (botPlay and d<120)) then atk.ok=true; teclaTxt(t('k7'),'5CFF5C'); teclaBaixa(true); teclaAnel(nil); semAnim(true,700); rolaT=getSongPosition(); playAnim('boyfriend','desvia',true); kauaDesvia();  setProperty('boyfriend.specialAnim',true); playSound('subst_vento',.7) end
    if S=='servers' and d<150 then kauaDesvia() end
    if d<-130 and not atk.viu then atk.ok=true end -- o PC engasgou e pulou o momento: nao pune
    if d<-130 or (atk.ok and d<0) then if atk.ok then cameraShake('game',.018,.22); playSound('subst_golpe',.35) else acerta() end; atk=nil; tira('perigo'); teclaSai(); tira('pedra','px','py','pz','pa'); if S=='servers' then estoura(1290,1120) end end
  end
  -- prender a respiracao
  local pp=getSongPosition(); if keyboardJustPressed('SPACE') then espT=pp end
  if prox[1] and not olha and pp>prox[1]-4*crochet and pp<prox[1] then
    if not avisoK then avisoK=true; lugarTecla(); teclaFaz(t('k1'),'FFD23A'); numK=nil end
    local f=(prox[1]-pp)/crochet; teclaAnel(f/4); teclaBaixa(false)
    local n=math.ceil(f); if n~=numK then numK=n; teclaTxt(t('k1')..'  '..n,'FFD23A'); playSound('subst_clique',.8) end
  end
  if olha then
    if pp<olha.fim then
      if keyboardJustPressed('SPACE') then olha.novo=true end; local seg=(keyboardPressed('SPACE') and (olha.novo or espT>olha.t0-4*crochet)) or botPlay; local g=(pp-olha.t0)/1000; local r=(olha.fim-pp)/1000
      setProperty('tk_b.scale.x',math.max(.001,(olha.fim-pp)/(olha.fim-olha.t0))); setProperty('tk_b.color',getColorFromHex(seg and '5CFF5C' or 'FF3020')); teclaBaixa(seg or math.floor(tempo*9)%2==0)
      teclaTxt((seg and t('k3') or t('k2')..'!')..'  '..string.format('%.1f',r),seg and '5CFF5C' or (math.floor(tempo*9)%2==0 and 'FFFFFF' or 'FF3020'))
      if seg then if getProperty('boyfriend.animation.curAnim.name')~='segura' then playAnim('boyfriend','segura',true) end; setProperty('boyfriend.specialAnim',true); setProperty('boyfriend.holdTimer',0)
      elseif g>.6 then setHealth(getHealth()-e*(difficultyName=='Easy' and .45 or .8)); cameraShake('game',.012,.05); setProperty('vinv.alpha',1); falhouAr=true; if not olha.g then olha.g=true; playSound('subst_golpe',.5) end end
    else olha=nil; teclaTxt(t('k4'),'FFFFFF'); teclaBaixa(false); setProperty('tk_b.visible',false); playSound('subst_msg',.7); runTimer('tk_sai',1.1); playAnim('dad','idle',true); setProperty('dad.specialAnim',false); setProperty('boyfriend.specialAnim',false); callMethod('boyfriend.dance',{}); doTweenAlpha('va','verm',0,.6); cenaPresa=false; corr(.12) end
  end
end
-- ================= batida
function onBeatHit()
  if S and direcaoBatida then direcaoBatida() end
  if not S then return end
  if curBeat%2==0 then for _,k in ipairs(S=='voice' and {'steph','kaua','raf'} or {'steph','kaua'}) do if S~='servers' and S~='hold' and S~='delete' then local a=getProperty(k..'.animation.curAnim.name'); if a and not string.find(tostring(a),'sing') and a~='sai' and (a~='hey' or getProperty(k..'.animation.curAnim.finished')) then callMethod(k..'.dance',{}) end end end end
  if (S=='recon' and curBeat>=112 and curBeat<216) or (S=='servers' and curBeat>=16 and curBeat<280) then
    local f=estagio==2 and .042 or .028; if getProperty('camGame.zoom')<getProperty('defaultCamZoom')+.03 then triggerEvent('Add Camera Zoom',tostring(f),tostring(f*.35)) end
    if estagio==2 then setProperty('camGame.angle',curBeat%2==0 and 1.1 or -1.1); doTweenAngle('cga','camGame',0,crochet/1000*.9,'quadOut') end
  end
end
local FALA={match={{5,'ste','m2'},{12,'kau','m3'},{26,'est','m3'},{38,'raf','m5'},{45,'raf','m4'}},recon={{2,'raf','m6'},{6,'est','r1'},{10,'ste','r2'},{14,'kau','r3'},{18,'raf','f1'},{20,'raf','f2'}},leave={{2,'est','h1'},{12,'kau','h2'},{33,'ste','h3'},{34,'kau','h4'}},servers={{3,'est','s1'},{25,'kau','s2'},{40,'kau','s3'},{71,'kau','e1'}},
 voice={{2,'kau','v1'},{12,'raf','f1'},{16,'est','v2'},{22,'ste','v3'},{36,'est','v4'}},hold={{3,'kau','w1'},{20,'est','w2'},{31,'kau','w3'},{53,'kau','w4'}},delete={{9,'raf','d1'},{20,'ste','d2'},{30,'est','d3'},{34,'kau','d4'},{57,'raf','d5'},{76,'ste','d6'},{90,'raf','d8'},{101,'est','d7'}}}
local CL={ini=40*16,fim=48*16,on=false,foi=false}
function clipeEntra()
  if CL.on or CL.foi or not checkFileExists('videos/subst_9.mp4') then return end
  CL.on=true; CL.foi=true; CL.t=getSongPosition(); playSound('subst_queda',1,'queda'); if DZ.solo>0 then soloFim(true) end; leve(true); cameraFlash('other','FFFFFF',.55)
  runHaxeCode([[ FlxG.sound.music.pause(); game.vocals.pause(); game.opponentVocals.pause(); game.canPause=false;
    var v=game.startVideo('subst_9',true,true,false,true); setVar('clipeFim',false);
    if(v!=null){ var f=function(){ setVar('clipeFim',true); }; v.finishCallback=f; v.onSkip=f; } else setVar('clipeFim',true); ]])
  callOnLuas('legendaVideo',{'subst_9'})
  if OMB then -- o clipe tapa a tela: ja troca os personagens e solta os que nao voltam mais
    triggerEvent('Change Character','dad','sub3-ombro'); triggerEvent('Change Character','bf','estevao-ombro')
    callOnLuas('dispensa',{'dad','sub3,estevao-virou'}); callOnLuas('dispensa',{'boyfriend','estevao-final'})
  end
end
function clipeSai()
  CL.on=false; playSound('subst_volta',.85); cancelTween('hudap'); setProperty('camHUD.alpha',1); if OMB and not middlescroll then setasVao('meio',true); ME=1 end
  if OMB then OMBON=true -- a parte dificil e vista do ombro do Estevao
    makeLuaSprite('ombro','subst/ombro',0,0); addLuaSprite('ombro',false); setObjectOrder('ombro',getObjectOrder('vazio')+1); setProperty('vazio.visible',false)
    triggerEvent('Change Character','dad','sub3-ombro'); triggerEvent('Change Character','bf','estevao-ombro'); setObjectOrder('boyfriendGroup',getObjectOrder('dadGroup')+1)
    foco={dad={1262,712,.505},bf={1292,732,.53}}; for _,k in ipairs({'plista','plista_t','pl_est','ps_est','pl_raf','ps_raf','pl_ste','ps_ste','pl_kau','ps_kau'}) do setProperty(k..'.visible',false) end; mira(1280,720,.505,true); playAnim('dad','berra',true); setProperty('dad.specialAnim',true); cameraShake('game',.02,1.1); if hscript then runHaxeFunction('pancada',{2.0}) end
  else triggerEvent('Change Character','bf','estevao-martelo') end; leve(false); cameraFlash('other','FFFFFF',.5)
  runHaxeCode('game.clearNotesBefore('..(CL.fim*stepCrochet-10)..'); game.setSongTime('..(CL.fim*stepCrochet)..'); game.canPause=true;')
  setProperty('cameraSpeed',1.6); pele(2)
end
function onStepHit()
  if not S then return end
  if VIRA[S] then viraPassa() end
  direcaoPasso(); mentePasso(); setasPasso()
  if S=='delete' and curStep>=CL.ini and curStep<CL.fim then clipeEntra() end
  if curStep%16==0 then for _,f in ipairs(FALA[S] or {}) do if f[1]*16==curStep then chat(f[2],t(f[3])) end end end
  if S=='recon' and curStep>=26*16 and curStep<28*16 and curStep%2==0 then corr(math.random(3,10)/10) end
end
-- ================= cenas
local function falsa() img('sf','subst/steph_falsa',1690,300,'game'); scaleObject('sf',1.25,1.25); end
local CENA={
match={
  steph=function() end,kaua=function() end,
  todos=function() triggerEvent('Hey!','BF','0.6'); cameraFlash('hud','40FFFFFF',.3); cenaPresa=true; mira(790,850,.80); runTimer('trio_fim',240/bpm*3.7) end,
  some=function() mira(1000,840,.86); cenaPresa=true; corr(.35) end,
  desconecta=function() setProperty('dad.visible',false); cameraShake('game',.01,.2); if hscript then runHaxeFunction('pancada',{1.6}) end; avisa(string.format(t('left'),N.raf),3); chat('sys',string.format(t('left'),N.raf)); lista('raf',false); corr(0); anim('steph','idle') end,
  reconecta=function() triggerEvent('Change Character','dad','rafael-falso'); setProperty('dad.visible',true); avisa(string.format(t('recon'),N.raf),5); chat('sys',string.format(t('recon'),N.raf)); lista('raf',true); setTextColor('pl_raf','FF3A2A'); mira(1000,800,1.05); doTweenAlpha('fim','preto',1,.9,'quadIn') end},
recon={
  jogo=function() end,
  celular=function() cenaPresa=true; mira(1010,810,.95); corr(.3) end,
  trava=function() corr(.8); cameraShake('game',.01,.4) end,
  silencio=function() setProperty('preto.alpha',1); mira(980,800,1.0,true); setProperty('camHUD.alpha',.0); corr(0); runTimer('abre',.6) end,
  transforma=function() rasgou=true; cancelTimer('abre'); cancelTween('ab'); setProperty('preto.alpha',0); setProperty('camHUD.alpha',1); setProperty('praca.visible',false); setProperty('casa.visible',false); setProperty('steph.visible',false); setProperty('kaua.visible',false); setProperty('inferno.visible',true); triggerEvent('Change Character','dad','sub1'); triggerEvent('Change Character','bf','estevao-medo'); playAnim('dad','transforma',true); setProperty('dad.specialAnim',true); setProperty('dad.skipDance',true); icoOp('sub'); mira(1060,760,.80,true); mira(1180,780,.60); setProperty('cameraSpeed',.6); setProperty('vin.alpha',.8); cameraFlash('other','70FF0000',.5); setTextColor('pl_raf','FF0000'); doTweenAlpha('ve','verm',.12,1.6) end,
  solta=function() rasgou=true; cancelTween('ab'); setProperty('preto.alpha',0); setProperty('camHUD.alpha',1); cenaPresa=false; setProperty('cameraSpeed',1.6); setProperty('dad.specialAnim',false); setProperty('dad.skipDance',false); pele(1); setProperty('verm.alpha',0); cameraFlash('other','FFFFFF',.35); corr(.22); foco={dad={1080,760,.56},bf={1560,860,.70}}; chat('raf','gggggggggg') end,
  ataque=function() ataque(12,'ataca') end,
  climax=function() pele(2); cameraFlash('other','70FF0000',.5); corr(.5); foco={dad={1100,740,.54},bf={1480,820,.60}}; chat('raf','s t a y') end,
  fim=function() cenaPresa=true; mira(1060,700,.95); corr(1.0); doTweenAlpha('fim','preto',1,.7,'quadIn') end},
leave={
  aviso=function() cameraShake('game',.006,.5); setProperty('vinv.alpha',.6) end,
  inquieta=function() nerv=(nerv or 0)+1; setProperty('steph.idleSuffix','-nervosa'); if not string.find(tostring(getProperty('steph.animation.curAnim.name')),'sing') then callMethod('steph.dance',{}) end; chat('ste',t(({'n1','n3','n6'})[nerv])) end,
  calma=function() setProperty('steph.idleSuffix',''); if nerv==1 then chat('est',t('n2')) end end,
  levanta=function() cenaPresa=true; mira(1330,820,.72); anim('steph','levanta'); setProperty('steph.specialAnim',true); semAnim(true,1300); playAnim('boyfriend','puxa',true); setProperty('boyfriend.specialAnim',true); chat('est',t('n4')); runTimer('solta_cam',2.2) end,
  cala=function() anim('kaua','cala'); setProperty('kaua.specialAnim',true); chat('kau',t('n5')) end,
  deita=function() end,
  senta=function() end,
  mouse=function() cenaPresa=true; mira(1540,800,.80); anim('steph','sai'); img('jan','subst/janela2',360,220,'other'); tex('jan_t',t('leaveq'),470,300,22,430,'left','101010'); setTextBorder('jan_t',0,'000000'); setObjectCamera('jan_t','other'); tex('jan1',t('b2'),490,420,18,140,'center','101010'); setTextBorder('jan1',0,'0'); setObjectCamera('jan1','other'); tex('jan2',t('b1')=='Reconnect' and 'Cancel' or '...',660,420,18,140,'center','101010'); setTextBorder('jan2',0,'0'); setObjectCamera('jan2','other'); img('cur','subst/cursor',900,560,'other'); tex('curn',N.ste,985,655,20,0,'left','4FB0FF'); setObjectCamera('curn','other'); doTweenX('cx','cur',510,1.4,'quadInOut'); doTweenY('cy','cur',390,1.4,'quadInOut'); doTweenX('cnx','curn',595,1.4,'quadInOut'); doTweenY('cny','curn',485,1.4,'quadInOut')
    makeLuaSprite('jani',nil,372,262); loadGraphic('jani','icons/icon-stephani',150,150); addAnimation('jani','a',{0},0,true); scaleObject('jani',.62,.62); setObjectCamera('jani','other'); addLuaSprite('jani',true); tex('jann',N.ste,372,362,15,96,'center','0D4A8A'); setTextBorder('jann',0,'0'); setObjectCamera('jann','other') end,
  saiu=function() playSound('subst_clique',1); for _,k in ipairs({'cx','cy','cnx','cny'}) do cancelTween(k) end; for _,k in ipairs({'jan','cur','jani'}) do tira(k) end; for _,k in ipairs({'jan_t','jan1','jan2','curn','jann'}) do removeLuaText(k,true) end; setProperty('steph.visible',false); cameraFlash('hud','FFFFFF',.25); avisa(string.format(t('left'),N.ste),4); chat('sys',string.format(t('left'),N.ste)); lista('ste',false); mira(1280,740,.54) end,
  voltou=function() avisa(string.format(t('joined'),N.ste),5); chat('sys',string.format(t('joined'),N.ste)); lista('ste',true); setTextColor('pl_ste','FF3A2A'); falsa(); setObjectOrder('sf',getObjectOrder('caixas')); setProperty('dad.visible',false); mira(1900,640,.95); corr(.5) end,
  corta=function() setProperty('preto.alpha',1) end},
servers={
  corre=function() cameraFlash('other','70FF0000',.4); corr(.18) end,
  joga=function() ataque(16,'joga') end,
  mapa2=function() trocaMapa('obby') end,
  mapa3=function() trocaMapa('castelo'); pele(2); corr(.42); foco={dad={1280,700,.525},bf={1300,770,.51},kaua={1250,770,.52}} end,
  salto=function() mira(1280,740,.62); corr(.8) end,
  escapou=function() cenaPresa=true; cameraFlash('other','FFFFFF',.6); setProperty('dad.visible',false); corr(0); setProperty('verm.alpha',0); setProperty('rua_castelo.animation.curAnim.frameRate',3); mira(1300,800,.62); playAnim('boyfriend','idle',true) end,
  entrou=function() avisa(string.format(t('joined'),N.ste),6); chat('sys',string.format(t('joined'),N.ste)); lista('ste',true); setTextColor('pl_ste','FF0000'); playSound('subst_msg',.6) end,
  fim=function() setProperty('preto.alpha',1) end}}
function trocaMapa(n) cameraFlash('other','FFFFFF',.35); if hscript then runHaxeFunction('pancada',{1.8}) end; for _,k in ipairs({'cidade','obby','castelo'}) do setProperty('rua_'..k..'.visible',k==n) end; avisa(string.format(t('now'),({obby='Obby 2009',castelo='Castle Wars 2010'})[n]),3) end
function onEvent(n,a,b)
  if not S then return end
  if n=='Cena' and CENA[S] and CENA[S][a] then CENA[S][a]() end
  if n=='Olha' then
    local p=getSongPosition(); olha={t0=p,fim=p+tonumber(b~='' and b or a)*1000,ini=true}; cenaPresa=true
    playAnim('dad','olha',true); setProperty('dad.specialAnim',true); mira(1180,730,.60); setProperty('verm.alpha',.07); corr(.45); cameraFlash('hud','66FF0000',.3)
table.remove(prox,1); avisoK=false; teclaFaz(t('k2'),'FF3020'); teclaAnel(nil); setProperty('tk_b.visible',true)
  end
end
function onTimerCompleted(n) menteTimer(n); if n=='vq' then doTweenAlpha('vq1','verm',.05,.5) end; if n=='tk_sai' and not olha and not atk then teclaSai() end; if string.sub(n,1,3)=='cac' then doTweenY(n..'y',n,getProperty(n..'.y')+620,.45,'quadIn'); doTweenAlpha(n..'z',n,0,.45,'quadIn') end; if n=='trio_fim' then cenaPresa=false end; if n=='solta_cam' and not olha then cenaPresa=false end; if n=='abre' and not rasgou then doTweenAlpha('ab','preto',.72,.8) end end
-- ================= desconectado
local mt=0
local QUEM={Replay='ghost3268901',['Restart']='vascao456',['Am I Him']='Estefv666'} -- musicas do Free Play usam a mesma tela
local RP={en={'Studio','He got it wrong again.','This attempt was deleted.','Try again','Give up','she starts over.'},pt={'Studio','Ele saiu errado de novo.','Esta tentativa foi apagada.','Tentar de novo','Desistir','ela começa de novo.'},es={'Studio','Salió mal otra vez.','Este intento fue eliminado.','Otra vez','Rendirse','ella empieza de nuevo.'},fr={'Studio','Encore raté.','Cet essai a été supprimé.','Réessayer','Abandonner','elle recommence.'},de={'Studio','Wieder falsch.','Dieser Versuch wurde gelöscht.','Nochmal','Aufgeben','sie fängt von vorn an.'},it={'Studio','È venuto sbagliato di nuovo.','Questo tentativo è stato eliminato.','Riprova','Rinuncia','lei ricomincia.'},ru={'Studio','Он снова получился не таким.','Эта попытка удалена.','Ещё раз','Сдаться','она начинает заново.'}} -- na Replay ninguem morre: ela so apaga e tenta outra vez
local function sai_() return S and N.est or QUEM[songName] end
function onGameOverStart()
  if not sai_() then return end
  if not S then local mp={['English']='en',['Português']='pt',['Español']='es',['Français']='fr',['Deutsch']='de',['Italiano']='it',['Русский']='ru'}; L=mp[getModSetting('language')] or 'en' end
  setPropertyFromClass('substates.GameOverSubstate','instance.boyfriend.visible',false)
  mt=0; unlockAchievement('sub_oof'); cheio('gof','101014',1); img('goj','subst/janela',360,235,'other'); tex('got',songName=='Replay' and RP[L][2] or t('lost'),470,300,26,430,'left','101010'); setTextBorder('got',0,'0'); setObjectCamera('got','other'); tex('got2',songName=='Replay' and RP[L][3] or t('lost2')..'\n(277)',470,336,17,430,'left','303030'); setTextBorder('got2',0,'0'); setObjectCamera('got2','other')
  tex('go1',songName=='Replay' and RP[L][4] or t('b1'),490,435,18,140,'center','101010'); setTextBorder('go1',0,'0'); setObjectCamera('go1','other'); tex('go2',songName=='Replay' and RP[L][5] or t('b2'),660,435,18,140,'center','101010'); setTextBorder('go2',0,'0'); setObjectCamera('go2','other'); tex('go3',TOQ and '' or '[ENTER]                [ESC]',490,492,14,320,'center'); setObjectCamera('go3','other')
end
function onUpdatePost(e) if S and jogou and not inGameOver then trioAnda(getSongPosition(),e) soltaPose() guardaQuadros() direcaoAnda(e) menteQuadro(e) setasAnda(e) end
 if S and not inGameOver and getProperty('camHUD.zoom')>1.018 then setProperty('camHUD.zoom',1.018) end
  if S and not inGameOver then -- trava a camera dentro do cenario com o zoom real deste quadro
    local z=getProperty('camGame.zoom'); local an=math.abs(getProperty('camGame.angle') or 0); if an>.05 then local zm=.502*(1+.031*an); if z<zm then z=zm; setProperty('camGame.zoom',z) end end; local hx,hy=(640+an*7)/z+4,(360+an*12)/z+4; local x,y=getProperty('camGame.scroll.x'),getProperty('camGame.scroll.y')
    local nx=hx>1280 and 640 or math.max(hx,math.min(2560-hx,x+640))-640; local ny=hy>720 and 360 or math.max(hy,math.min(1440-hy,y+360))-360
    if nx~=x then setProperty('camGame.scroll.x',nx) end; if ny~=y then setProperty('camGame.scroll.y',ny) end
  end
 if inGameOver and sai_() and mt<9 then local v=mt; mt=mt+e; if songName=='Replay' then if v<2 and mt>=2 then tex('gm1',RP[L][6],340,520,20,600,'center','E8E8F0'); setObjectCamera('gm1','other') end; return end
  if v<1.6 and mt>=1.6 then tex('gm1',string.format(t('left'),sai_()),340,520,20,600,'center'); setObjectCamera('gm1','other') end
  if v<3.4 and mt>=3.4 then tex('gm2',string.format(t('joined'),sai_()),340,550,20,600,'center','FF3A2A'); setObjectCamera('gm2','other'); playSound('subst_msg',.7); if sai_()~=N.est then return end; makeLuaSprite('gmi',nil,565,60); loadGraphic('gmi','icons/icon-estevao',150,150); addAnimation('gmi','b',{1},0,true); setObjectCamera('gmi','other'); setProperty('gmi.alpha',0); addLuaSprite('gmi',true); doTweenAlpha('gmia','gmi',1,2.5) end
end end
function onGameOverConfirm(r) if sai_() and r then setTextString('got','...'); setProperty('goj.color',getColorFromHex('B0FFB0')) end end
-- ================= zerou a semana 1: a tela de titulo apodrece
local foi=false
local function medalha(k) if not isAchievementUnlocked(k) then unlockAchievement(k); ganho=(ganho or 0)+100 end end
function CL_on(e) if not CL.on then return false end; CL.r=(CL.r or 0)+e; if CL.r>35.95 and not CL.pt then CL.pt=true; playSound('subst_ponte',.8) end; setPropertyFromClass('backend.Conductor','songPosition',CL.t); if getVar('clipeFim')==true then clipeSai() end; return CL.on end
function onEndSong()
  if S and not botPlay and not foi and not pagou and not getProperty('practiceMode') and not getPropertyFromClass('states.PlayState','chartingMode') then
    pagou=true; local a=rating or 0; ganho=(a>=.95 and 100) or (a>=.90 and 70) or (a>=.80 and 45) or 20; ganho=math.floor(ganho*(difficultyName=='Easy' and .5 or (difficultyName=='Hard' and 1.5 or 1))); if misses==0 and hits>20 then ganho=ganho+30 end
    if S=='recon' then medalha('sub_met') end
    if S=='leave' and not falhouAr then medalha('sub_breath') end
    if S=='servers' then medalha('sub_week1') end
    if misses==0 and hits>20 then medalha('sub_admin') end
    initSaveData('substitute'); setDataFromSave('substitute','rbx',(tonumber(getDataFromSave('substitute','rbx',0)) or 0)+ganho); flushSaveData('substitute')
  end
  if S=='servers' and isStoryMode and not foi and checkFileExists('videos/subst_5.mp4') then foi=true; leve(true); startVideo('subst_5',true); return Function_Stop end
  if S=='servers' and isStoryMode and foi and not placou then placou=true; callOnLuas('placarSemana',{}); return Function_Stop end
  if S=='delete' and isStoryMode and not foi and checkFileExists('videos/subst_10.mp4') then foi=true; leve(true); startVideo('subst_10',true); callOnLuas('legendaVideo',{'subst_10'}); return Function_Stop end
  if S and not isStoryMode and not foi then
    if not botPlay and not getProperty('practiceMode') then runHaxeCode("import backend.Highscore; import backend.Song; Highscore.saveScore(Song.loadedSongName, game.songScore, PlayState.storyDifficulty, game.ratingPercent);") end
    foi=true; loadSong('Server Lobby',1); return Function_Stop end
end
function onDestroy() if S then setPropertyFromClass('openfl.Lib','application.window.title','SUBSTITUTE') end end

-- ================= DIRECAO: cada musica tem os proprios momentos de camera e efeito
ROSTO={match={dad={956,850},bf={1670,830},steph={712,830},kaua={516,820}},recon={dad={964,850},bf={1690,840}},leave={dad={800,250},bf={1566,850},steph={1933,850},kaua={1078,860}},servers={dad={1240,630},bf={1616,780},kaua={985,720}},
 voice={dad={735,480},bf={1944,830},kaua={2200,810},raf={237,740},steph={1465,750},clone={750,850}},hold={dad={970,490},bf={1940,840},kaua={1540,880}},delete={dad={1235,250},bf={1560,880},clone={748,830}}}
-- {compasso, o que, ...}
-- 'solo': so o Estevao na tela, do comeco ao fim da frase dele (cor do fundo, compassos). um por musica, dois na DELETE
ROTEIRO={ -- cada musica tem o efeito que e so dela, e nenhum se repete toda hora
match={{8,'cara','bf',1.0,6},{16,'danca',4},{20,'cara','kaua',1.1,8},{30,'todos','F5CD30',2},{34,'pulo',4},{40,'aberto',1},{44,'barras',3},{44,'cara','dad',1.25,8,true}},
recon={{8,'barras',4},{8,'cara','dad',1.2,14,true},{20,'cara','dad',1.4,14,true},{28,'pulsa',6},{32,'fantasma',2},{36,'solo','D81408',3},{44,'explode'},{46,'tomba',3},{52,'cara','dad',1.15,6,true}},
leave={{3,'cara','steph',1.05,7,true},{11,'cara','kaua',1.05,6,true},{18,'cara','dad',1.25,7,true},{25,'cara','bf',1.0,6,true},{33,'barras',2}},
servers={{5,'tomba',3},{10,'fantasma',2},{20,'cara','dad',1.05,7,true},{26,'pulo',3},{32,'cara','kaua',.95,6},{40,'solo','FFFFFF',4},{44,'explode'},{50,'tomba',3},{58,'cara','kaua',.95,4},{64,'pulsa',4}},
voice={{0,'barras',4},{0,'cara','dad',1.0,14,true},{8,'cara','steph',1.05,6},{12,'danca',2},{20.2,'cara','clone',1.35,4,true},{26,'fantasma',2},{32.5,'todos','D81408',1.5},{36,'pulsa',4},{42,'cara','dad',1.1,8,true}},
hold={{0,'cara','kaua',1.0,14,true},{8,'cara','dad',1.0,6},{16,'tomba',2},{22,'cara','kaua',1.15,6},{28,'barras',6},{34,'explode'},{36,'pulsa',4},{42,'cara','dad',1.1,6,true},{48,'todos','000000',2},{54,'cara','kaua',1.35,12,true}},
delete={{0,'barras',7},{0,'cara','dad',1.15,28,true},{8,'explode'},{14,'fantasma',2},{20,'cara','dad',1.3,7,true},{39.25,'cara','dad',1.3,4},{39.75,'apaga'},{50,'tomba',2},{54,'pulsa',4},{58,'solo','D81408',2},{64,'cara','dad',1.2,7,true},{70,'pulo',4},{76,'explode'},{80,'amigos',20},{88,'danca',4},{94,'todos','000000',2},{98,'cara','dad',1.35,8,true},{100,'solo','FFFFFF',4}}}
-- as 4 setas do jogador mudam de lugar juntas. {compasso em que ele volta a cantar, lugar}: o aviso aparece 2 compassos antes e elas andam 1 antes
SETAS={match={},recon={},servers={},voice={},hold={},delete={}} -- a seta fica do lado em que o Estevao esta; quando ele esta no meio, so as dele aparecem
RI=1; DZ={pulo=-1,pulsa=-1,danca=-1,tomba=-1,fant=-1,cara=-1,barras=-1,solo=-1,amigos=-1}
local BG={match={'praca'},recon={'praca','inferno'},leave={},servers={},voice={'arena'},hold={'arena'},delete={'vazio','ombro','mente'}}
local function todos() local o={'dad','boyfriend'}; for k in pairs(EXT) do o[#o+1]=k end; return o end
function direcaoPrepara()
  for i,q in ipairs({'bar1','bar2'}) do makeLuaSprite(q,nil,-40,i==1 and -100 or 720); makeGraphic(q,1360,100,'000000'); setObjectCamera(q,'hud'); addLuaSprite(q,false); setObjectOrder(q,0) end
  makeLuaSprite('silf',nil,-400,-400); makeGraphic('silf',8,8,'FFFFFF'); scaleObject('silf',420,280); setProperty('silf.visible',false); addLuaSprite('silf',false)
  local m=9999; for _,k in ipairs({'dadGroup','boyfriendGroup'}) do m=math.min(m,getObjectOrder(k)) end; for k in pairs(EXT) do local x=tonumber(runHaxeCode("return game.members.indexOf(getVar('"..k.."'));")); if x and x>=0 then m=math.min(m,x) end end
  if getObjectOrder('silf')<m then m=m-1 end; setObjectOrder('silf',m) -- atras de TODOS os personagens
  runHaxeCode([[ import flixel.FlxSprite; import flixel.tweens.FlxTween;
    var fila=[]; for(i in 0...4){ var s=new FlxSprite(); s.visible=false; fila.push(s); } var vz=0; setVar('fila',fila);
    function fantasma(quem,dx,cor){ var c=quem=='dad'?game.dad:(quem=='bf'?game.boyfriend:getVar(quem)); if(c==null||c.frame==null||!c.visible) return; var s=fila[vz%4]; vz++; FlxTween.cancelTweensOf(s); FlxTween.cancelTweensOf(s.scale);
      s.frames=c.frames; s.frame=c.frame; s.antialiasing=c.antialiasing; s.origin.set(c.origin.x,c.origin.y); s.offset.set(c.offset.x,c.offset.y); s.scale.set(c.scale.x,c.scale.y); s.flipX=c.flipX; s.setPosition(c.x,c.y); s.scrollFactor.set(c.scrollFactor.x,c.scrollFactor.y); s.alpha=.55; s.color=cor; s.visible=true; s.cameras=[game.camGame];
      var g=quem=='dad'?game.dadGroup:(quem=='bf'?game.boyfriendGroup:c); if(game.members.indexOf(s)>=0) game.remove(s,true); game.insert(game.members.indexOf(g),s);
      FlxTween.tween(s,{x:c.x+dx,alpha:0},.42,{onComplete:function(t){ s.visible=false; }}); } ]])
end
local flash=nil
function luzes() if flash==nil then flash=getPropertyFromClass('backend.ClientPrefs','data.flashing')~=false end; return flash end
local function solta_cara() if DZ.cara>0 then DZ.cara=-1; if DZ.presa then DZ.presa=nil; cenaPresa=false end; setProperty('cameraSpeed',1.4); fq=nil; ft=-9999; local a=DZ.vol; if a then mira(a[1],a[2],a[3]) end end end
function soloFim(seco) DZ.solo=-1; local d=seco and .01 or .35; doTweenAlpha('silfa','silf',0,d,'quadIn'); doTweenColor('solob','boyfriend','FFFFFF',d,'quadIn'); for _,k in ipairs(todos()) do if k~='boyfriend' then doTweenAlpha('sol'..k,k,1,d,'quadIn'); doTweenColor('sco'..k,k,'FFFFFF',d,'quadIn') else cancelTween('sco'..k) end end end
FAZ={
 cara=function(q,z,b,lento) if olha or (cenaPresa and not DZ.presa) then return end; local r=ROSTO[S][q]; if S=='recon' and curStep>=28*16 then r=({dad={860,540},bf={1840,840}})[q] end; if OMBON then r=({dad={1280,310},bf={1400,960}})[q] end; if MT.on or MT.pre and not MT.acabou then return end; if not r then return end
   if DZ.cara<0 then DZ.vol={alvo.x,alvo.y,alvo.z} end; DZ.presa=true; cenaPresa=true; DZ.cara=curDecBeat+b
   if lento then setProperty('cameraSpeed',.55) else setProperty('cameraSpeed',2.6) end; mira(r[1],r[2],z) end,
 aberto=function(b) solta_cara(); mira(1280,760,.52); triggerEvent('Add Camera Zoom','.05','.03') end,
 barras=function(c) DZ.barras=curDecBeat+c*4; for i,q in ipairs({'bar1','bar2'}) do doTweenY(q..'t',q,i==1 and -36 or 656,.7,'quadOut') end end,
 pulo=function(c) DZ.pulo=curDecBeat+c*4 end, pulsa=function(c) DZ.pulsa=curDecBeat+c*4 end, danca=function(c) DZ.danca=curDecBeat+c*4 end, tomba=function(c) DZ.tomba=curDecBeat+c*4 end, fantasma=function(c) DZ.fant=curDecBeat+c*4 end,
 solo=function(cor,c)
   if olha or MT.on then return end; DZ.solo=curDecBeat+c*4; DZ.corS=cor; setProperty('silf.color',getColorFromHex(cor)); setProperty('silf.alpha',0); setProperty('silf.visible',true); doTweenAlpha('silfa','silf',1,.22,'quadOut'); doTweenColor('solob','boyfriend','000000',.22,'quadOut')
   for _,k in ipairs(todos()) do if k~='boyfriend' then doTweenAlpha('sol'..k,k,0,.2,'quadOut') end end
   local z=S=='servers' and .72 or (OMBON and .62 or .84); FAZ.cara('bf',z,c*4,true); setProperty('cameraSpeed',1.9); local r=ROSTO[S].bf; if S=='recon' then r={1840,840} end; if not OMBON then mira(r[1]-(LG=='meio' and 0 or 270),r[2]+120,z) end; triggerEvent('Add Camera Zoom','.06','.02'); DZ.fant=DZ.solo end,
 todos=function(cor,c)
   if olha or MT.on then return end; DZ.solo=curDecBeat+c*4; DZ.corS=cor; setProperty('silf.color',getColorFromHex(cor)); setProperty('silf.alpha',0); setProperty('silf.visible',true); doTweenAlpha('silfa','silf',1,.18,'quadOut')
   for _,k in ipairs(todos()) do doTweenColor('sco'..k,k,cor=='000000' and 'FF2A14' or '000000',.18,'quadOut') end; if DZ.cara<0 then DZ.vol={alvo.x,alvo.y,alvo.z} end; DZ.presa=true; cenaPresa=true; DZ.cara=DZ.solo; setProperty('cameraSpeed',1.9); if S=='match' then mira(1190,840,.60) else mira(S=='voice' and 1400 or 1280,745,(S=='delete' and .505) or (S=='servers' and .53) or .56) end; triggerEvent('Add Camera Zoom','.06','.02') end,
 apaga=function() if S=='delete' and not CL.foi and checkFileExists('videos/subst_9.mp4') then doTweenAlpha('hudap','camHUD',0,.28,'quadIn') end end,
 explode=function() if luzes() then cameraFlash('hud','B0FFFFFF',.5) end; cameraShake('game',.02,.5); triggerEvent('Add Camera Zoom','.12','.05'); if hscript then runHaxeFunction('pancada',{1.8}) end end,
 amigos=function(c) DZ.amigos=curDecBeat+c*4; if checkFileExists('images/subst/mente_boa.png') and OMBON then makeLuaSprite('lembra','subst/mente_boa',0,0); scaleObject('lembra',2,2); setProperty('lembra.alpha',0); addLuaSprite('lembra',false); setObjectOrder('lembra',getObjectOrder('ombro')+1); doTweenAlpha('lembraa','lembra',.85,1.6,'sineInOut') end end, -- as memorias dos amigos ficam com ele
}
function direcaoPasso()
  if not DZ.pronto then return end
  local R=ROTEIRO[S]; if not R then return end
  while R[RI] and R[RI][1]*16<=curStep do local r=R[RI]; RI=RI+1; if curStep-r[1]*16<16 then FAZ[r[2]](r[3],r[4],r[5],r[6]) end end
end
local function tempoDe(k) return DZ[k]>0 and curDecBeat<DZ[k] end
function direcaoBatida()
  if not DZ.pronto then return end
  local par=curBeat%2==0
  if tempoDe('pulsa') then triggerEvent('Add Camera Zoom','.030','.012'); for _,b in ipairs(BG[S]) do if luaSpriteExists(b) then cancelTween('bgc'..b); setProperty(b..'.color',getColorFromHex('FF9A90')); doTweenColor('bgc'..b,b,'FFFFFF',crochet/1000*.9,'quadOut') end end end
  if DZ.solo>0 and curDecBeat<DZ.solo-.5 then triggerEvent('Add Camera Zoom','.028','.012'); if luzes() then setProperty('silf.color',getColorFromHex(DZ.corS=='FFFFFF' and 'DCE4EC' or (DZ.corS=='000000' and '3A0804' or (DZ.corS=='F5CD30' and 'FFE680' or 'FF4A30')))); doTweenColor('silfc','silf',DZ.corS,crochet/1000*.8,'quadOut') end end
  if tempoDe('pulo') then for i=0,7 do local y=getPropertyFromGroup('strumLineNotes',i,'y'); DZ['y'..i]=DZ['y'..i] or y; noteTweenY('sp'..i,i,DZ['y'..i],.001); setPropertyFromGroup('strumLineNotes',i,'y',DZ['y'..i]+((i%2==0)==par and -14 or 10)*(downscroll and -1 or 1)); noteTweenY('sp'..i,i,DZ['y'..i],crochet/1000*.8,'backOut') end end
  if tempoDe('danca') then doTweenAngle('dng','camGame',par and 1.4 or -1.4,crochet/1000*.95,'sineInOut') end
  if tempoDe('tomba') and curBeat%2==0 then DZ.lado=-(DZ.lado or 1); setProperty('camGame.angle',DZ.lado*2.6); doTweenAngle('dng','camGame',0,crochet/1000*1.8,'quadOut') end
end
function direcaoAnda(e)
  if not DZ.pronto then return end
  if DZ.cara>0 and curDecBeat>=DZ.cara then solta_cara() end
  if DZ.amigos>0 and curDecBeat>=DZ.amigos then DZ.amigos=-1; if luaSpriteExists('lembra') then doTweenAlpha('lembraa','lembra',0,.8) end end
  if luaSpriteExists('lembra') then setProperty('lembra.y',math.sin(getSongPosition()/900)*12) end
  if DZ.solo>0 and curDecBeat>=DZ.solo then soloFim() end
  if DZ.barras>0 and curDecBeat>=DZ.barras then DZ.barras=-1; for i,q in ipairs({'bar1','bar2'}) do doTweenY(q..'t',q,i==1 and -100 or 720,.5,'quadIn') end end
  if DZ.danca>0 and curDecBeat>=DZ.danca then DZ.danca=-1; doTweenAngle('dng','camGame',0,.4,'sineOut') end
end
function direcaoNota(q) if DZ.pronto and tempoDe('fant') then runHaxeFunction('fantasma',{q=='boyfriend' and 'bf' or q,(DZ.fl or 1)*(DZ.solo>0 and 150 or 90),DZ.solo>0 and 0xFF000000 or (q=='dad' and 0xFFFF5040 or 0xFF60A0FF)}); DZ.fl=-(DZ.fl or 1) end end

-- ================= CONSCIENCIA: cantando contra si mesmo, o bicho tenta entrar na cabeca do Estevao e ele resiste (compassos 24 a 38)
MT={a=24*16,b=38*16,f=0,al=0,luz=0,pux=0,t=0,corda={},on=false,acabou=false}
do
local FR={en={'let me in','stop fighting','you are me','GIVE UP','get out of my head','i remember them','NO.'},pt={'me deixa entrar','para de lutar','tu sou eu','DESISTE','sai da minha cabeça','eu lembro deles','NÃO.'},es={'déjame entrar','deja de luchar','tú eres yo','RÍNDETE','sal de mi cabeza','me acuerdo de ellos','NO.'},fr={'laisse-moi entrer','arrête de lutter','tu es moi','ABANDONNE','sors de ma tête','je me souviens d\'eux','NON.'},de={'lass mich rein','hör auf zu kämpfen','du bist ich','GIB AUF','raus aus meinem kopf','ich erinnere mich an sie','NEIN.'},it={'fammi entrare','smetti di lottare','tu sei me','ARRENDITI','esci dalla mia testa','mi ricordo di loro','NO.'},ru={'впусти меня','хватит бороться','ты это я','СДАВАЙСЯ','вон из моей головы','я помню их','НЕТ.'}}
-- {compasso, de quem e a vez, x, y, zoom, corte, frase}
local PL={{24,1,1280,720,.505,true,1},{25,1,860,800,.80},{26,0,1700,820,.72,false,5},{27,0,1790,850,1.0},{28,1,1280,470,.72,false,2},{29,1,900,820,.70},{30,0,1700,820,.66},{31,0,1790,850,.95,false,6},{32,1,1280,430,.78,false,3},{33,1,860,830,.85},{34,0,1700,800,.70},{35,0,1790,840,1.1,false,7},{36,1,1280,600,.60,false,4},{37,1,1280,720,.505}}
-- pontas dos dedos -> onde a corda prende nele
CORDAS={{1600,665,1722,1000},{1752,820,1795,880},{1976,905,1972,1005},{2165,804,1925,870},{2261,580,1850,715}}
local function camada(tag,arq,z,al) makeLuaSprite(tag,'subst/'..arq,0,0); scaleObject(tag,z,z); setProperty(tag..'.alpha',al); addLuaSprite(tag,false) end
function menteCarrega() if S=='delete' then MT.tem=checkFileExists('images/subst/mente.png') and checkFileExists('images/subst/mente_bicho.png'); if MT.tem then for _,k in ipairs({'mente','mente_esc','mente_boa','mente_ruim','mente_bicho','mente_quebra','mente_racha1','mente_racha2','mente_racha3'}) do precacheImage('subst/'..k) end; addCharacterToList('estevao-raiva','boyfriend') end end end
local function menteFrase(i)
  local s=(FR[L] or FR.en)[i]; local dele=i>4; MT.k=(MT.k or 0)+1; local g='mfr'..MT.k%3
  for i_=0,2 do local h='mfr'..i_; if luaTextExists(h) then if h==g then for _,q in ipairs({'x','a'}) do cancelTween(g..q) end; removeLuaText(g,true) else cancelTween(h..'a'); doTweenAlpha(h..'a',h,0,.18) end end end
  local z=alvo.z; local x0=alvo.x-1280; local yy=alvo.y+((dele and (i==7 and 150 or 235) or 300)-360)/z
  tex(g,s,x0,yy,math.floor((dele and (i==7 and 120 or 50) or 66)/z),2560,'center',dele and 'FFFFFF' or 'C9DCEC'); setObjectCamera(g,'game'); setScrollFactor(g,1,1); setTextBorder(g,5,dele and '2E5E7C' or '05080C'); setProperty(g..'.alpha',0)
  setObjectOrder(g,getObjectOrder('mbicho')+1); setProperty(g..'.angle',dele and 0 or (MT.k%2==0 and 3 or -3)); doTweenAlpha(g..'a',g,.92,.18); doTweenX(g..'x',g,x0+(dele and 40 or -40),crochet/1000*7,'linear'); runTimer('mfr'..MT.k%3,crochet/1000*5)
end
function menteTimer(n) if string.sub(n,1,3)=='mfr' and luaTextExists(n) then doTweenAlpha(n..'a',n,0,.5) end end
function menteEntra()
  MT.on=true; cenaPresa=true; setasDe(3); if not middlescroll then setasVao('dir',true) end; DZ.cara=-1; DZ.presa=nil; setProperty('vazio.visible',false)
  camada('mente','mente',4/3,1); camada('mesc','mente_esc',4/3,0); camada('mboa','mente_boa',2,0); camada('mruim','mente_ruim',2,0); camada('mbicho','mente_bicho',1,0)
  for _,k in ipairs({'plista','plista_t','pl_est','ps_est','pl_raf','ps_raf','pl_ste','ps_ste','pl_kau','ps_kau'}) do setProperty(k..'.visible',false) end
  MT.vin=getProperty('vin.alpha'); setProperty('vin.alpha',0); setProperty('verm.alpha',0)
  local o=getObjectOrder('vazio'); for i,k in ipairs({'mente','mesc','mboa','mruim','mbicho'}) do setObjectOrder(k,o+i) end
  for i=1,#CORDAS do local g='mco'..i; makeLuaSprite(g,nil,0,0); makeGraphic(g,8,8,'FFFFFF'); setProperty(g..'.origin.x',4); setProperty(g..'.origin.y',0); setProperty(g..'.color',getColorFromHex(i%2==0 and 'FFFFFF' or 'BFD4E6')); setProperty(g..'.alpha',0); addLuaSprite(g,true); setObjectOrder(g,getObjectOrder('boyfriendGroup')); MT.corda[i]=0 end
  triggerEvent('Change Character','bf','estevao-raiva'); setProperty('boyfriend.x',getProperty('boyfriend.x')-80); MT.bx=getProperty('boyfriend.x')
  runHaxeCode([[ import flixel.FlxSprite; import flixel.tweens.FlxTween; import flixel.tweens.FlxEase; import backend.Paths; var rf=[new FlxSprite(),new FlxSprite()]; for(s in rf){ s.visible=false; game.insert(game.members.indexOf(game.dadGroup),s); }
    function reflexo(chao,al){ var cs=[game.dad,game.boyfriend]; for(i in 0...2){ var c=cs[i]; var s=rf[i]; if(c==null||c.frame==null||al<=0){ s.visible=false; continue; }
      if(s.frames!=c.frames) s.frames=c.frames; s.frame=c.frame; s.origin.set(c.origin.x,c.origin.y); s.offset.set(c.offset.x,c.offset.y); s.scale.set(c.scale.x,-c.scale.y); s.antialiasing=c.antialiasing; s.x=c.x; s.y=2*chao-c.y+2*c.offset.y-2*c.origin.y; s.alpha=al; s.color=0xFFA8C4D4; s.visible=true; } }
    function banho(f){ for(c in [game.dad,game.boyfriend]) if(c!=null) c.setColorTransform(.80-.34*f,.98-.36*f,1.06-.30*f,1,26*(1-f),40*(1-f),52*(1-f),0); }
    var an=[]; for(i in 0...5){ var s=new FlxSprite(); s.loadGraphic(Paths.image('subst/mente_anel')); s.visible=false; s.antialiasing=true; game.insert(game.members.indexOf(game.dadGroup),s); an.push(s); } var av=0;
    function anel(x,y,a){ var s=an[av%5]; av++; FlxTween.cancelTweensOf(s); FlxTween.cancelTweensOf(s.scale); s.setPosition(x-256,y-64); s.scale.set(.35,.35); s.alpha=a; s.visible=true; FlxTween.tween(s.scale,{x:1.7,y:1.7},1.3,{ease:FlxEase.quadOut}); FlxTween.tween(s,{alpha:0},1.3,{onComplete:function(t){ s.visible=false; }}); }
    function reflexoFim(){ for(s in an){ FlxTween.cancelTweensOf(s); FlxTween.cancelTweensOf(s.scale); game.remove(s,true); s.destroy(); } an=[]; game.boyfriend.setColorTransform(1,1,1,1,0,0,0,0); game.dad.setColorTransform(1,1,1,1,0,0,0,0); for(s in rf){ s.visible=false; game.remove(s,true); s.frames=null; s.destroy(); } rf=[]; } ]])
end
function menteSai()
  MT.on=false; MT.acabou=true; setasDe(2); cenaPresa=false; runHaxeFunction('reflexoFim',{}); corr(.12)
  for _,k in ipairs({'mente','mesc','mboa','mruim','mbicho'}) do removeLuaSprite(k,true) end; for i=1,#CORDAS do removeLuaSprite('mco'..i,true) end; for i=0,2 do if luaTextExists('mfr'..i) then for _,q in ipairs({'x','a'}) do cancelTween('mfr'..i..q) end; removeLuaText('mfr'..i,true) end end
  for _,k in ipairs({'plista','plista_t','pl_est','ps_est','pl_raf','ps_raf','pl_ste','ps_ste','pl_kau','ps_kau'}) do setProperty(k..'.visible',true) end; setProperty('vazio.visible',true); setProperty('vin.alpha',MT.vin or .38); setProperty('verm.alpha',.05); setProperty('boyfriend.x',MT.bx+80); triggerEvent('Change Character','bf','estevao-final'); callOnLuas('dispensa',{'boyfriend','estevao-raiva'})
  for i=1,3 do if luaSpriteExists('mrc'..i) then removeLuaSprite('mrc'..i,true) end end; playSound('subst_vidro',.95)
  makeAnimatedLuaSprite('mqb','subst/mente_quebra',0,0); addAnimationByPrefix('mqb','a','quebra',0,false); setGraphicSize('mqb',1280,720); setObjectCamera('mqb','hud'); addLuaSprite('mqb',false); setObjectOrder('mqb',0); playAnim('mqb','a',true); MT.vidro=getSongPosition()
  setProperty('camGame.angle',0); foco={dad={1280,700,.505},bf={1290,760,.53}}; mira(1280,760,.95,true); mira(1280,720,.505); cameraShake('game',.02,.6); triggerEvent('Add Camera Zoom','.1','.05')
end
function mentePasso()
  if not MT.tem or MT.acabou then return end
  if curStep>=MT.a-8 and curStep<MT.a and not MT.pre then MT.pre=true; cenaPresa=true; setProperty('cameraSpeed',3); local r=ROSTO.delete.bf; mira(r[1],r[2],1.7); corr(.5) end -- entra na cabeca dele
  if curStep>=MT.a and curStep<MT.b and not MT.on then menteEntra() end
  if MT.on and curStep>=MT.b then menteSai(); return end
  if not MT.on then return end
  for i=1,3 do if curStep>=37*16+4*i and MT.rc~=i and (MT.rc or 0)<i then MT.rc=i; if i>1 then removeLuaSprite('mrc'..(i-1),true) end; makeLuaSprite('mrc'..i,'subst/mente_racha'..i,0,0); setObjectCamera('mrc'..i,'hud'); addLuaSprite('mrc'..i,false); setObjectOrder('mrc'..i,0); playSound('subst_trinca',.6+.12*i); cameraShake('game',.006*i,.18); triggerEvent('Add Camera Zoom',tostring(.012*i),'0') end end
  for i,p in ipairs(PL) do if not p.f and curStep>=p[1]*16 then p.f=true
    if curStep<p[1]*16+16 then MT.al=p[2]; setProperty('cameraSpeed',p[6] and 1.4 or 1.7); mira(p[3],p[4],p[5],p[6]); if p[7] then menteFrase(p[7]) end; corr(p[2]==1 and .15 or 0)
      if p[1]%4==2 then MT.luz=1.4; triggerEvent('Add Camera Zoom','.05','.02') elseif p[1]%4==0 and i>1 then cameraShake('game',.012,.4) end end end end
end
function menteNota(q) if not MT.on then return end
  if q=='dad' then runHaxeFunction('anel',{748,MT.chao or 1128,.55}) else runHaxeFunction('anel',{1812,MT.chao or 1128,.9}) end
  if q=='dad' then MT.pux=1; if MT.f>.5 then setProperty('boyfriend.holdTimer',0) end
  else MT.luz=1.25; for i=1,#CORDAS do if MT.corda[i]>0 then MT.corda[i]=-math.abs(MT.corda[i]); triggerEvent('Add Camera Zoom','.02','.01'); break end end end
end
function menteQuadro(e)
  if MT.vidro then local q=math.floor((getSongPosition()-MT.vidro)/1000*25); if q<0 or q>24 then MT.vidro=nil; removeLuaSprite('mqb',true) else setProperty('mqb.animation.curAnim.curFrame',q) end end
  if not MT.on then return end
  MT.t=MT.t+e; local T_=MT.t; MT.f=MT.f+(MT.al-MT.f)*math.min(1,e*5); MT.luz=MT.luz+((1-MT.al)*.75-MT.luz)*math.min(1,e*4); MT.pux=math.max(0,MT.pux-e*3.2); local f=MT.f
  local function vis(k,a) setProperty(k..'.alpha',a); setProperty(k..'.visible',a>.015) end
  vis('mesc',f); vis('mboa',1-f); vis('mruim',f); vis('mbicho',f*f)
  local dy=math.sin(T_*.7)*10; setProperty('mboa.y',dy); setProperty('mruim.y',dy); local bx,by=math.sin(T_*.9)*14,math.sin(T_*1.3)*9-26*(1-f)+MT.pux*16; setProperty('mbicho.x',256+bx); setProperty('mbicho.y',by+25)
  local x0=MT.bx+(MT.al==1 and math.sin(T_*46)*(2+7*MT.pux)*f or 0); setProperty('boyfriend.x',x0)
  local c=math.floor(f*10+.5); if c~=MT.c then MT.c=c; runHaxeFunction('banho',{f}) end
  for i,p in ipairs(CORDAS) do local g='mco'..i; local k=MT.corda[i]
    if MT.al==1 then k=math.min(1,math.abs(k)+e*(2.2+i*.35)) elseif k<0 then k=math.min(0,k+e*5) end; MT.corda[i]=k; local a=math.abs(k)
    local ax,ay=p[1]+bx+math.sin(T_*1.7+i)*10,p[2]+by+math.cos(T_*2.1+i)*8-MT.pux*(i%2==0 and 22 or 8); local tx,ty=p[3]+x0-MT.bx,p[4]; local ddx,ddy=tx-ax,ty-ay; local n=math.sqrt(ddx*ddx+ddy*ddy)
    setProperty(g..'.x',ax-4); setProperty(g..'.y',ay); setProperty(g..'.scale.x',.55+.3*MT.pux); setProperty(g..'.scale.y',n*a/8); setProperty(g..'.angle',math.deg(math.atan2(-ddx,ddy))+(k<0 and math.sin(T_*30+i)*14 or 0)); setProperty(g..'.visible',a>.02); setProperty(g..'.alpha',math.min(.9,a*1.4)) end
  runHaxeFunction('reflexo',{MT.chao or 1128,.26}); if MT.al==1 then setProperty('camGame.angle',math.sin(T_*1.1)*1.5*f*(curStep>=37*16 and 0 or 1)) else setProperty('camGame.angle',getProperty('camGame.angle')*math.max(0,1-e*4)) end
end
end

-- ================= as setas mudam de lugar (sempre as 4 juntas) e avisam antes
do
local ONDE={dir={732,92},esq={92,732},meio={412,92}} -- x da primeira seta do jogador e do outro
local AQUI={en='SING HERE',pt='CANTA AQUI',es='CANTA AQUÍ',fr='CHANTE ICI',de='SING HIER',it='CANTA QUI',ru='ПОЙ ЗДЕСЬ'}
local QI,AV=1,nil; LG='dir'
function lugarTecla() if middlescroll then return end; local g=AV and AV.l or LG; TX=g=='dir' and 180 or (g=='esq' and 780 or 50) end
local function avisoSai() if not AV then return end; for i=0,3 do cancelTween('avs'..i); removeLuaSprite('avs'..i,true) end; cancelTween('avty'); removeLuaText('avt',true); removeLuaSprite('avp',true); AV=nil end
local function aviso(l) avisoSai(); AV={l=l,t=getSongPosition()}; local x=ONDE[l][1]; local y=getPropertyFromGroup('playerStrums',0,'y')
  makeLuaSprite('avp',nil,x-10,0); makeGraphic('avp',468,720,'5CFF5C'); setObjectCamera('avp','hud'); setProperty('avp.alpha',0); addLuaSprite('avp',false); setObjectOrder('avp',0)
  for i=0,3 do local g='avs'..i; makeAnimatedLuaSprite(g,'noteSkins/'..(MT.on and 'mente' or SK[0]),0,0); addAnimationByPrefix(g,'e',({[0]='arrowLEFT','arrowDOWN','arrowUP','arrowRIGHT'})[i],24,false); playAnim(g,'e',true); scaleObject(g,.7,.7); setObjectCamera(g,'hud'); setProperty(g..'.color',getColorFromHex('7CFF7C')); setProperty(g..'.x',x+i*112+56-getProperty(g..'.width')/2); setProperty(g..'.y',y+56-getProperty(g..'.height')/2); setProperty(g..'.alpha',0); addLuaSprite(g,false) end
  tex('avt',AQUI[L] or AQUI.en,x-16,downscroll and y-130 or y+206,34,480,'center','7CFF7C'); setTextFont('avt',L=='ru' and 'roblox.ttf' or 'bungee.ttf'); setTextBorder('avt',3,'000000'); playSound('subst_clique',.9) end
function setasVao(l,ja) LG=l; local d=ja and .001 or crochet/1000*1.1; for i=0,3 do noteTweenX('mvp'..i,4+i,ONDE[l][1]+i*112,d,'cubeInOut'); noteTweenX('mvo'..i,i,ONDE[l][2]+i*112,d,'cubeInOut') end
  doTweenX('mvpi','pista',ONDE[l][1]-42,d,'cubeInOut'); doTweenX('mvq','quem',ONDE[l][2],d,'cubeInOut'); setVar('acx',l=='meio' and 1070 or 640); setProperty('cmb.x',l=='meio' and 970 or 540)
  for _,k in ipairs({'plista','plista_t','pl_est','pl_raf','pl_ste','pl_kau','ps_est','ps_raf','ps_ste','ps_kau'}) do local a=l=='meio' and 0 or ((string.find(k,'pl_') or string.find(k,'ps_')) and (LVI[string.sub(k,4)]==false and .35 or 1) or (k=='plista' and .95 or 1)); if S~='servers' then doTweenAlpha('lst'..k,k,a,d) end end end
function setasPasso()
  if S=='delete' and not middlescroll and not INI and jogou then INI=true; if curStep<MT.a then setasVao('meio',true) end end
  if middlescroll or not SETAS[S] then return end; local m=SETAS[S][QI]; if not m then return end
  if curStep>=m[1]*16 then QI=QI+1; if LG~=m[2] then avisoSai(); setasVao(m[2]) end; return end
  if curStep>=(m[1]-1)*16 and LG~=m[2] then setasVao(m[2]); if AV then for i=0,3 do doTweenAlpha('avs'..i,'avs'..i,0,.3) end end end
  if curStep>=(m[1]-2)*16 and curStep<(m[1]-1)*16 and not AV and LG~=m[2] then aviso(m[2]) end
end
function setasAnda(e)
  if not AV then return end; local p=getSongPosition()-AV.t; local bt=(p/crochet)%1; local on=LG~=AV.l; local a=on and (.35+.65*(1-bt)) or 1
  if on then for i=0,3 do setProperty('avs'..i..'.alpha',math.min(1,p/150)*a*.9) end end; setProperty('avp.alpha',math.min(1,p/150)*(on and .07+.10*(1-bt) or .05)); setProperty('avt.alpha',a); local z=1+.14*(1-bt)^2; scaleObject('avt',z,z,false)
  if p>crochet*7.2 or p<0 then avisoSai() end
end
end
