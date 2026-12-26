luaDebugMode=false
-- Am I Him?: o bicho e so uma linha. quando canta, a onda da voz desenha o rosto de quem ele pegou. o Estevao e de verdade (boneco colorido).
local L='en'
local T={
en={a1="i came to say goodbye.",a2="you're not them.",a3="you can't do him. he stayed.",r1="why? you just got here.",r2="don't go.",r3="hey! you're early.",r4="...",r5="mine.",l1="you don't have to be him.",l2="what was that note?",l3="again.",l4="it was a good one.",gg="gg",en="%s is online",sa="%s has left the game.",po="players online",sd="This server has shut down.",sc="Score",mi="Misses",ac="Accuracy"},
pt={a1="eu vim me despedir.",a2="você não é eles.",a3="ele você não consegue. ele ficou.",r1="por quê? você acabou de chegar.",r2="não vai.",r3="ei! você chegou cedo.",r4="...",r5="minha.",l1="você não precisa ser ele.",l2="que nota foi aquela?",l3="de novo.",l4="era uma nota boa.",gg="gg",en="%s está online",sa="%s saiu do jogo.",po="jogadores online",sd="Este servidor foi desligado.",sc="Pontos",mi="Erros",ac="Precisão"},
es={a1="vine a despedirme.",a2="tú no eres ellos.",a3="a él no puedes. él se quedó.",r1="¿por qué? acabas de llegar.",r2="no te vayas.",r3="¡hey! llegaste temprano.",r4="...",r5="mía.",l1="no tienes que ser él.",l2="¿qué nota fue esa?",l3="otra vez.",l4="era una buena nota.",gg="gg",en="%s está en línea",sa="%s salió del juego.",po="jugadores en línea",sd="Este servidor se ha cerrado.",sc="Puntos",mi="Fallos",ac="Precisión"},
fr={a1="je suis venu dire au revoir.",a2="tu n'es pas eux.",a3="lui, tu ne peux pas. il est resté.",r1="pourquoi ? tu viens d'arriver.",r2="ne pars pas.",r3="hé ! tu es en avance.",r4="...",r5="à moi.",l1="tu n'as pas besoin d'être lui.",l2="c'était quoi, cette note ?",l3="encore.",l4="c'était une belle note.",gg="gg",en="%s est en ligne",sa="%s a quitté la partie.",po="joueurs en ligne",sd="Ce serveur a fermé.",sc="Score",mi="Ratés",ac="Précision"},
de={a1="ich wollte mich verabschieden.",a2="du bist nicht sie.",a3="ihn kannst du nicht. er ist geblieben.",r1="warum? du bist doch gerade erst da.",r2="geh nicht.",r3="hey! du bist früh dran.",r4="...",r5="meine.",l1="du musst nicht er sein.",l2="was war das für ein Ton?",l3="nochmal.",l4="es war ein guter Ton.",gg="gg",en="%s ist online",sa="%s hat das Spiel verlassen.",po="Spieler online",sd="Dieser Server wurde heruntergefahren.",sc="Punkte",mi="Fehler",ac="Genauigkeit"},
it={a1="sono venuto a salutare.",a2="tu non sei loro.",a3="lui non ti riesce. lui è rimasto.",r1="perché? sei appena arrivato.",r2="non andare.",r3="ehi! sei in anticipo.",r4="...",r5="mia.",l1="non devi essere lui.",l2="che nota era quella?",l3="ancora.",l4="era una bella nota.",gg="gg",en="%s è online",sa="%s ha lasciato il gioco.",po="giocatori online",sd="Questo server è stato chiuso.",sc="Punti",mi="Errori",ac="Precisione"},
ru={a1="я пришёл попрощаться.",a2="ты не они.",a3="его ты не можешь. он остался.",r1="почему? ты же только пришёл.",r2="не уходи.",r3="привет! ты рано.",r4="...",r5="моя.",l1="тебе не нужно быть им.",l2="что это была за нота?",l3="ещё раз.",l4="это была хорошая нота.",gg="gg",en="%s в сети",sa="%s покинул игру.",po="игроков онлайн",sd="Этот сервер закрыт.",sc="Очки",mi="Промахи",ac="Точность"}}
local function t(k) return (T[L] or T.en)[k] or T.en[k] end
local function vis(g,b) setProperty(g..'.visible',b) end
local bar,ei=0,1
sumiu=false
BP=0
BO=0
semOp=false
atras=false
mostraEla=false
local pagou,foi,acabou=false,false,false
local zo,zoA=1,1
local SN={[0]='LEFT','DOWN','UP','RIGHT'}
local PZ={[0]=1,2,3,4}
local O={abre=0,amp=0,vol=.05,queb=0,brilho=0,dx=0,r=1,g=1,b=1}     -- estado das ondas
local Q={abre=0,amp=.35,vol=.05,queb=0,brilho=0,dx=0,r=1,g=1,b=1}   -- alvo
local ROSTO={raf=0,ste=1,ele=2,ela=3,seu=4,kau=5}
ROSTO_=ROSTO
local quem='raf'
local ca,cb,mx=0,0,1
local ultO=-9999
local copia={}      -- como o jogador tocou: 1 acertou, 0 errou
local usa=0
local shaderOn=false
local foco='g'
local gente='est'
local cel=''
local function gs() return 'g_'..tostring(gente)..cel end
local function estilo(c) if c~=cel then setProperty(gs()..'.alpha',.001); cel=c; playAnim(gs(),'idle',true) end end
local ultG=-9999
local SK=nil
-- cada trecho tem a seta do seu estilo: {compasso, seta de quem joga, seta da criatura}
local TR={{0,'blocos','blocos'},{10.9,'onda','onda'},{35.9,'blocos','blocos'},{43.5,'blocos','onda'},{56.9,'ondac','onda'},{67.9,'blocos','onda'}}
local function trecho(b) local r=TR[1]; for _,x in ipairs(TR) do if b>=x[1] then r=x end end; return r end
local function skinDe(b,meu) local r=trecho(b); return meu and r[2] or r[3] end
local function setas(b) if SK then for i=0,7 do setPropertyFromGroup('strumLineNotes',i,'texture','noteSkins/'..SK) end; return end
  for i=0,3 do setPropertyFromGroup('playerStrums',i,'texture','noteSkins/'..skinDe(b,true)); setPropertyFromGroup('opponentStrums',i,'texture','noteSkins/'..skinDe(b,false)) end end
local gx=0
local mis=0
local gz,gzA=1,1
local wide=nil
local COSY=720-540*.62
local cV={est=0,ela=0}
local function costas(k) wide=k end
local fundo=1
local real=false          -- o rosto do dev: colorido, sem onda
local modo=0
local function dia(v) real=v; vis('ond',not v); setProperty('pr.color',getColorFromHex(v and 'FFFFFF' or '000000')); if not v then setProperty('g_ele.alpha',.001) end end
local MED=44
local medT=true
local function apagaHud(k) playSound('subst_clique',.7); if k=='med' then medT=false; for i=1,MED do setProperty('md'..i..'.visible',false) end else for _,q in ipairs(k) do setProperty(q..'.visible',false) end end end
local function mist(a,b) if a then mis=1; ca=ROSTO_[a]*5; cb=ROSTO_[b]*5; mx=0 else mis=0 end end
local function tex(tag,s,x,y,sz,w,al,cor,cam) makeLuaText(tag,s,w or 0,x,y); setTextFont(tag,'roblox.ttf'); setTextSize(tag,sz); setTextAlignment(tag,al or 'center'); setTextColor(tag,cor or 'FFFFFF'); setTextBorder(tag,2,'000000'); setObjectCamera(tag,cam or 'hud'); setProperty(tag..'.antialiasing',true); addLuaText(tag,true) end
local GEN={est={'Estefv666','7DB8FF'},ela={'ghost3268901','FF8AD0'},raf={'GhostyRafa','FF6B6B'},ste={'Tetxxs','6BE0A0'},ele={'jpfmcarneid','FFC04D'},eu={'???','FFFFFF'}}
local CH={}
local chT=0
local function chatDes() for i=1,2 do local l=CH[#CH-2+i]; setTextString('cn'..i,l and (l[1]~='' and l[1] or 'Server') or ''); setTextString('cm'..i,l and l[3] or ''); if l then setTextColor('cn'..i,l[1]~='' and l[2] or '9AA0B0'); setTextColor('cm'..i,l[1]=='' and 'C4C8D2' or 'FFFFFF') end end; chT=4.6 end
local function chat(n,c,m) CH[#CH+1]={n,c,m}; chatDes(); playSound('subst_msg',.35) end
local function fala(q,s) local g=GEN[q]; chat(g[1],g[2],t(s)) end
local function troca(id) if cb~=id then ca=cb; cb=id; mx=0 end end
local function rosto(k) quem=k; troca(ROSTO[k]*5) end
local function onda(o) for k,v in pairs(o) do Q[k]=v end end
local function ja(o) for k,v in pairs(o) do Q[k]=v; O[k]=v end end
function onCreate()
  local op=getModSetting('language'); L=({['Português']='pt',['Español']='es',['Français']='fr',['Deutsch']='de',['Italiano']='it',['Русский']='ru'})[op] or 'en'
  setPropertyFromClass('openfl.Lib','application.window.title','SUBSTITUTE - Am I Him?'); setPropertyFromClass('flixel.FlxG','mouse.visible',false)
  makeLuaSprite('pr','subst/praca',0,0); scaleObject('pr',.6,.6); setProperty('pr.x',-128); setProperty('pr.y',-43); setProperty('pr.color',getColorFromHex('3A4470')); addLuaSprite('pr')
  makeLuaSprite('ond','subst/ai_rostos',0,0); setGraphicSize('ond',1280,720); updateHitbox('ond'); setProperty('ond.x',0); setProperty('ond.y',0); setScrollFactor('ond',0,0); setProperty('ond.antialiasing',true); setProperty('ond.visible',false); addLuaSprite('ond')
end
function onCreatePost()
  for _,p in ipairs({'timeBar','timeTxt','gf','dad','iconP1','iconP2'}) do vis(p,false) end
  setProperty('camZoomingMult',0); setProperty('isCameraOnForcedPos',true); setProperty('skipCountdown',true); setProperty('showRating',false); setProperty('showComboNum',false); setProperty('showCombo',false)
  runHaxeCode("game.healthBar.setColors(0xFF303030,0xFFFFFFFF); for(n in game.unspawnNotes) n.noteSplashData.disabled=true; return null;")
  makeLuaSprite('luzE',nil,-150,-100); makeGraphic('luzE',1600,950,'000000'); setProperty('luzE.alpha',1); setObjectCamera('luzE','other'); addLuaSprite('luzE',true)
  makeLuaSprite('br',nil,-150,-100); makeGraphic('br',1600,950,'FFFFFF'); setProperty('br.alpha',0); addLuaSprite('br',true)
  tex('rat','',0,0,22,448,'center'); setTextFont('scoreTxt','chat.ttf'); setTextSize('scoreTxt',16); setProperty('camHUD.alpha',0); pts()
  vis('boyfriend',false)
  for _,k in ipairs({'ele','est','ela','estC','elaC'}) do makeAnimatedLuaSprite('g_'..k,'subst/ai_'..k,0,0); addAnimationByPrefix('g_'..k,'idle','idle_',12,true); for _,d in ipairs({'L','D','U','R'}) do addAnimationByPrefix('g_'..k,'c'..d,'c'..d..'_',24,false) end; addAnimationByPrefix('g_'..k,'erra','erra_',14,false); if k=='ela' then addAnimationByPrefix('g_'..k,'aperta','aperta_',12,false) end; playAnim('g_'..k,'idle',true); scaleObject('g_'..k,1/.6,1/.6); setProperty('g_'..k..'.alpha',.001); addLuaSprite('g_'..k,true) end; setProperty('g_est.alpha',1)
  makeAnimatedLuaSprite('masc','subst/ai_masc',0,0); addAnimationByPrefix('masc','a','masc_',15,false); playAnim('masc','a',true); setProperty('masc.animation.curAnim.paused',true); scaleObject('masc',1/.6,1/.6); setProperty('masc.alpha',.001); addLuaSprite('masc',true)
  for i,k in ipairs({'est','ela'}) do makeAnimatedLuaSprite('c_'..k,'subst/ai_costas',640-480*.35,720-540*.62); addAnimationByPrefix('c_'..k,'i',k..'_',7,true); playAnim('c_'..k,'i',true); scaleObject('c_'..k,.7,.7); setProperty('c_'..k..'.alpha',.001); addLuaSprite('c_'..k,true) end
  makeLuaSprite('tec','subst/tecla0',470,500); makeLuaSprite('tec1','subst/tecla1',470,506); for _,k in ipairs({'tec','tec1'}) do setObjectCamera(k,'hud'); setProperty(k..'.alpha',.001); addLuaSprite(k,true) end
  tex('tct','DELETE',470,532,30,340,'center','D42A2A'); setTextBorder('tct',0,'000000'); vis('tct',false)
  for _,k in ipairs({'g_est','g_estC','g_elaC','g_ela','g_ele','masc','c_est','c_ela','pr'}) do setScrollFactor(k,0,0) end
  if not middlescroll then for i=0,3 do for _,g in ipairs({'opponentStrums','playerStrums'}) do setPropertyFromGroup(g,i,'x',416+112*i) end end end
  local cy=downscroll and 10 or 430
makeLuaSprite('chb','subst/ai_chat',16,cy); setObjectCamera('chb','hud'); addLuaSprite('chb',true)
  for i=1,2 do local y0=cy+(i-1)*88; tex('cn'..i,'',32,y0+58,21,370,'left'); tex('cm'..i,'',32,y0+82,25,372,'left'); for _,k in ipairs({'cn','cm'}) do setTextFont(k..i,'chat.ttf'); setTextBorder(k..i,0,'000000'); setProperty(k..i..'.alpha',0) end end
  for i=1,MED do makeLuaSprite('md'..i,nil,420+(i-1)*10,0); makeGraphic('md'..i,6,40,'FFFFFF'); setObjectCamera('md'..i,'hud'); addLuaSprite('md'..i,true) end; for _,k in ipairs({'healthBar','healthBarBG'}) do pcall(function() vis(k,false) end) end
  tex('fimt','',140,300,44,1000,'center','FFFFFF','other'); tex('fimt2','',140,370,24,1000,'center','A8A8B4','other')
  if shadersEnabled then shaderOn=true
    runHaxeCode([[ var s=game.createRuntimeShader('ondas'); game.getLuaObject('ond').shader=s; setVar('ods',s);
      function ondU(a,b,c,d,e,f,g,h,i,j,r,v,z,w,y,mo){ s.setFloat('modo',mo); s.setFloat('mis',w); s.setFloat('fundo',y); s.setFloat('tm',a); s.setFloat('abre',b); s.setFloat('amp',c); s.setFloat('vol',d); s.setFloat('queb',e); s.setFloat('ca',f); s.setFloat('cb',g); s.setFloat('mx',h); s.setFloat('brilho',i); s.setFloat('dx',j); s.setFloatArray('cor',[r,v,z]); }
      ondU(.01,.01,.01,.01,.01,.01,.01,.01,.01,.01,1.0,1.0,1.0,.001,1.0,.001); return null; ]])
  end
  initSaveData('substitute'); local sk=getDataFromSave('substitute','usa_vidro',false)==true and 'mente' or nil
  SK=sk; local W=stepCrochet*16
  for i=0,getProperty('unspawnNotes.length')-1 do setPropertyFromGroup('unspawnNotes',i,'texture','noteSkins/'..(sk or skinDe((getPropertyFromGroup('unspawnNotes',i,'strumTime')+30)/W,getPropertyFromGroup('unspawnNotes',i,'mustPress')))) end
  setas(0)
end
function pts() setTextString('scoreTxt',t('sc')..'  '..score..'      '..t('mi')..'  '..misses..'      '..t('ac')..'  '..(hits>0 and string.format('%.1f%%',rating*100) or '--')) end
function onUpdateScore() pts() end
local function online(i,s,c) chat('','B4B8C4',s) end
local function some() end
local function escuro(v,d) doTweenColor('prc','pr',v,d or 1,'linear') end
local function corta(f,q) foco=f; if q then setProperty(gs()..'.alpha',.001); gente=q end; if f=='b' then O.abre=math.max(O.abre,.25) end end
local CI=1
local CO={{0,'g'},{11.95,'b'},{15.97,'g'},{17.97,'b'},{18.97,'g'},{19.97,'b'},{20.97,'g'},{21.97,'b'},{22.97,'g'},{23.97,'b'},{24.97,'g'},{25.97,'b'},{26.97,'g'},{27.97,'b'},{28.48,'g'},{28.97,'b'},{29.48,'g'},{29.97,'b'},{30.48,'g'},{30.97,'b'},{31.48,'g'},{31.97,'b'},{32.48,'g'},{32.97,'b'},{33.48,'g'},{33.97,'b'},{34.48,'g'},{34.97,'b'},{37.97,'g'},{39.97,'b'},{43.55,'b'},{44.5,'g','ela'},{47.2,'b'},{47.9,'g'},{52.97,'b'},{53.97,'g'},{54.97,'b'},{55.97,'g'},{56.97,'b'},{57.97,'g'},{58.97,'b'},{61.97,'g'},{63.97,'b'},{65.97,'g'},{67.97,'g'},{68.97,'b'},{69.97,'g'},{70.97,'b'},{71.97,'g'},{72.97,'b'},{73.47,'g'},{73.97,'b'},{74.47,'g'},{74.97,'b'},{75.48,'g'},{76.4,'b'},{77.97,'g'},{78.97,'b'},{80.2,'g'}}
local EV={
{.1,function() doTweenAlpha('le','luzE',0,4) end},{2.6,function() doTweenAlpha('hu','camHUD',1,1) end},{4.3,function() fala('est','a1') end},
{6,function() online(1,string.format(t('en'),'GhostyRafa')) end},{7,function() online(2,string.format(t('en'),'Tetxxs')) end},{8,function() online(3,string.format(t('en'),'KCMGCM')) end},
{9.4,function() fala('est','a2') end},{10.6,function() some(); escuro('000000',2) end},
-- a linha
{11,function() setProperty('ond.visible',true); ja({brilho=0,abre=0,vol=.03}); onda({brilho=1}) end},
{11.9,function() rosto('raf'); onda({abre=1}) end},{12.3,function() fala('raf','r1') end},{13.85,function() onda({abre=0}) end},{14,function() rosto('ste'); onda({abre=1}) end},{14.3,function() fala('ste','r2') end},{14.9,function() onda({abre=.15}) end},
-- o Kaua ele nao consegue
{15,function() rosto('kau'); onda({abre=1,queb=1}) end},{15.9,function() onda({abre=0,queb=0}) end},{16.2,function() fala('est','a3') end},
{17.95,function() rosto('raf'); onda({abre=1}) end},{19,function() rosto('ste'); onda({abre=.0}) end},
{19.95,function() onda({abre=1}); rosto('raf'); zoA=1.04 end},{21,function() onda({abre=.12}) end},{21.95,function() rosto('ste'); onda({abre=1}) end},{23,function() onda({abre=.12}) end},{23.95,function() rosto('kau'); onda({abre=1,queb=1}) end},{25,function() onda({abre=.12,queb=0}) end},{25.95,function() rosto('raf'); onda({abre=1,queb=.25}) end},{27,function() onda({abre=.12}) end},
{27.95,function() rosto('raf'); onda({abre=1,queb=.2}); zoA=1.09 end},{28.5,function() onda({abre=.3}) end},{29,function() rosto('ste'); onda({abre=1}) end},{29.5,function() onda({abre=.3}) end},{30,function() rosto('kau'); onda({abre=1,queb=1}) end},{30.5,function() onda({abre=.3,queb=.3}) end},{31,function() rosto('raf'); onda({abre=1}) end},{31.5,function() onda({abre=.3}) end},{32,function() rosto('ste'); onda({abre=1,queb=.5}) end},{32.5,function() onda({abre=.3}) end},{33,function() rosto('raf'); onda({abre=1,queb=.6}) end},{33.5,function() onda({abre=.3}) end},{34,function() rosto('ste'); onda({abre=1,queb=.8}) end},{34.25,function() rosto('kau') end},{34.5,function() rosto('raf') end},{34.75,function() rosto('ste') end},{35,function() rosto('kau'); onda({queb=1.3}) end},{35.25,function() rosto('raf') end},{35.4,function() rosto('ste') end},{35.55,function() rosto('kau') end},{35.8,function() ja({abre=0,queb=0,vol=0}); zoA=1 end},
-- o rosto do dev, perfeito
{35.97,function() rosto('ele'); onda({abre=1,vol=.05,g=.93,b=.80}) end},{36.4,function() fala('ele','r3') end},{40,function() zoA=1.06 end},
{43.55,function() ja({abre=0,vol=0}); onda({g=1,b=1}); zoA=1 end},
-- ela
{44,function()  end},{44.45,function() setProperty('g_ela.alpha',.001) end},
{45.2,function() fala('ela','l1',3.4) end},{47.2,function() onda({abre=.05,queb=1,vol=.2}) end},{48.6,function() onda({abre=0,queb=0,vol=.02}) end},{49.4,function() fala('eu','r4') end},{52.2,function() onda({brilho=1}); fala('ela','l2') end},
{53.3,function() rosto('seu'); onda({abre=.35}) end},{55,function() onda({abre=.7}) end},{55.6,function() fala('eu','r5') end},{57,function() onda({abre=1}) end},{58.6,function() fala('ela','l3',2) end},
{60,function() onda({abre=1,r=1,g=.80,b=.93}); zoA=1.05; setProperty('pr.color',getColorFromHex('000000')) end},{64,function() onda({r=1,g=.70,b=.88}) end},{68,function() zoA=1.10; onda({r=1,g=.86,b=.62}) end},{71.5,function() online(1,'4/4 '..t('po'),'FFFFFF') end},{72.4,function() some() end},
{75.8,function() playAnim('g_ela','aperta',true); ultG=getSongPosition()+900; onda({r=1,g=1,b=1}) end},{76,function() onda({abre=.0,brilho=1,vol=.02}); zoA=1 end},
{76.9,function() rosto('seu'); onda({abre=.5,brilho=.8}) end},{78,function() onda({abre=.12,brilho=.6}) end},{79,function() onda({abre=0,brilho=.45}) end},{79.6,function() onda({brilho=0}) end},
-- de manha
{80.4,function() setProperty('ond.visible',false); escuro('FFE9D2',6) end},{81.9,function() fala('ela','l4',3.2) end},{84.6,function() fala('ela','gg',2.4) end},{85.4,function() online(1,string.format(t('sa'),'ghost3268901'),'D8D8D8'); doTweenAlpha('bfa','g_ela',0,.8); sumiu=true; doTweenAlpha('hu','camHUD',.7,.5) end},{86.4,function() online(2,'0/4 '..t('po'),'D8D8D8') end},
{87,function() setProperty('luzE.alpha',1); setProperty('camHUD.alpha',0); acabou=true; setTextString('fimt',t('sd')); setTextString('fimt2','THE END.') end}}
for _,x in ipairs({{29.97,function() mist('raf','ste') end},{30.45,function() mist(nil) end},{32.97,function() mist('ste','raf') end},{33.45,function() gzA=1.10 end},{33.97,function() mist('raf','ste') end},{34.45,function() mist(nil) end},{34.95,function() gzA=1; mist('ste','kau') end},{35.9,function() mist(nil) end},{39.9,function() costas('est') end},{42.7,function() costas(nil) end},{10.9,function() setas(10.9) end},{35.9,function() setas(35.9) end},{43.5,function() setas(43.5) end},{56.9,function() setas(56.9) end},{67.9,function() setas(67.9) end},{44.2,function() setProperty('masc.alpha',1) end},{44.55,function() setProperty('masc.animation.curAnim.paused',false); playAnim('masc','a',true) end},{45.12,function() setProperty('masc.alpha',.001); mostraEla=true end},{49,function() gzA=1.08 end},{50,function() gzA=1 end},{58.97,function() costas('ela') end},{61.9,function() costas(nil) end},{65.97,function() gzA=1.08 end},{67.9,function() gzA=1 end},{75.1,function() doTweenAlpha('tca','tec',1,.2); setProperty('tct.visible',true) end},{75.82,function() cancelTween('tca'); setProperty('tec.alpha',.001); setProperty('tec1.alpha',1); setProperty('tct.y',542); playSound('subst_clique',.8) end},{76.1,function() setProperty('tec1.alpha',.001); setProperty('tct.visible',false) end},{77.2,function() onda({queb=.5}) end},{79,function() onda({queb=1.2}) end},{19.94,function() modo=1 end},{27.94,function() modo=2 end},{35.79,function() modo=0 end},{35.99,function() dia(true) end},{19.96,function() estilo('C') end},{35.97,function() estilo('') end},{56.96,function() estilo('C') end},{67.96,function() estilo('') end},{41,function() vis('ond',true); real=false; setProperty('g_ele.alpha',.001); runTimer('dv',.09) end},{42.5,function() vis('ond',true); real=false; setProperty('g_ele.alpha',.001); runTimer('dv',.14) end},{43.54,function() dia(false) end},{61.96,function() rosto('ela'); atras=true end},{63.96,function() rosto('seu'); atras=false end},{65.96,function() rosto('ela'); atras=true end},{67.96,function() rosto('seu'); atras=true; fundo=0; setProperty('pr.color',getColorFromHex('B08AA0')); setProperty('br.alpha',.7); doTweenAlpha('br','br',0,.8) end},{72,function() doTweenColor('prc','pr','FFD9B8',4,'linear') end},{75.8,function() fundo=1; atras=false; cancelTween('prc'); setProperty('pr.color',getColorFromHex('000000')) end},{76.25,function() apagaHud('med') end},{76.75,function() apagaHud({'scoreTxt','rat'}) end},{77.25,function() semOp=true; apagaHud({'chb'}) end},{77.75,function() for i=1,2 do apagaHud({'cn'..i,'cm'..i}) end end},{80.3,function() vis('chb',true); for i=1,2 do vis('cn'..i,true); vis('cm'..i,true) end end}}) do EV[#EV+1]=x end
table.sort(EV,function(a,b) return a[1]<b[1] end)
local function pose(d) troca(ROSTO[quem]*5+(d==nil and 0 or PZ[d])) end
function opponentNoteHit(id,d,ty,su)
  if su then ultO=getSongPosition(); return end
  BO=1
  if real then playAnim('g_ele','c'..({[0]='L','D','U','R'})[d],true) end
  ultO=getSongPosition(); if mis==0 then pose(d) end; O.vol=.30
  if bar>=18 and bar<35 and #copia>0 then usa=usa%#copia+1 -- ele repete como voce tocou, com os erros
    if copia[usa]==0 then O.queb=1.4; setProperty('opponentVocals.volume',0); runTimer('volta',.22); cameraShake('game',.004,.12) end end
end
local RN={sick={'ADMIN!','FFFFFF'},good={'PRO','D8D8D8'},bad={'NOOB','A8A8A8'},shit={'OOF','808080'}}
function goodNoteHit(id,d,ty,su) if su then ultG=math.max(ultG,getSongPosition()); return end; playAnim(gs(),'c'..({[0]='L','D','U','R'})[d],true); ultG=getSongPosition(); if bar<35 then copia[#copia+1]=1; if #copia>24 then table.remove(copia,1) end end; local r=RN[getPropertyFromGroup('notes',id,'rating') or '']; if r then setTextString('rat',r[1]..(combo>4 and '  '..combo or '')); setTextColor('rat',r[2]); cancelTween('rf'); setProperty('rat.alpha',1); doTweenAlpha('rf','rat',0,.55,'quadIn') end end
function noteMiss(id,d,ty,su) playAnim(gs(),'erra',true); ultG=getSongPosition(); if not su and bar<35 then copia[#copia+1]=0; if #copia>24 then table.remove(copia,1) end end end
function onUpdatePost(e)
  e=e*(playbackRate or 1)
  if inGameOver then return end
  local ms=getSongPosition(); bar=ms/(stepCrochet*16)
  while CO[CI] and bar>=CO[CI][1] do corta(CO[CI][2],CO[CI][3]); CI=CI+1 end
  while EV[ei] and bar>=EV[ei][1] do EV[ei][2](); ei=ei+1 end
  if chT>0 then chT=chT-e; local a=math.min(1,math.max(0,chT/.6)); setProperty('chb.alpha',a); for i=1,2 do setProperty('cn'..i..'.alpha',a); setProperty('cm'..i..'.alpha',a) end end
  if mis==0 and ms-ultO>420 and cb%5~=0 then pose(nil) end
  BP=BP*math.exp(-9*e); if real then setProperty('g_ele.scale.x',(1+.012*BO)/.6); setProperty('g_ele.scale.y',(1+.012*BO)/.6); BO=BO*math.exp(-9*e); setProperty('g_ele.alpha',foco=='b' and 1 or .001); if ms-ultO>480 and getProperty('g_ele.animation.curAnim.name')~='idle' then playAnim('g_ele','idle',true) end end
  if ms-ultG>560 and getProperty(gs()..'.animation.curAnim.name')~='idle' then playAnim(gs(),'idle',true) end
  local ga=foco=='b' and 0 or 1; if gente=='ela' and not mostraEla then ga=0 end; gz=gz+(gzA-gz)*math.min(1,e*5); if not sumiu then setProperty(gs()..'.alpha',math.max(.001,ga)) end;  setProperty(gs()..'.scale.x',gz/.6); setProperty(gs()..'.scale.y',gz/.6); setProperty(gs()..'.x',0); setProperty(gs()..'.y',3*math.sin(ms/1000*math.pi*.83)+BP*7); Q.dx=0
  for _,q in ipairs({'est','ela'}) do local a=q==wide and 1 or 0; cV[q]=a>cV[q] and math.min(1,cV[q]+e/1.1) or math.max(0,cV[q]-(a<1 and e/.6 or 0)); local v=1-(1-cV[q])^3; setProperty('c_'..q..'.alpha',math.max(.001,v)); setProperty('c_'..q..'.y',COSY+190*(1-v)) end
  if not middlescroll then local vo=getPropertyFromClass('backend.ClientPrefs','data.opponentStrums') and not semOp; for i=0,3 do setPropertyFromGroup('opponentStrums',i,'alpha',vo and (foco=='g' and .12 or .42) or 0) end end
  for k,v in pairs(Q) do if foco=='g' and k=='abre' and not atras then v=0 elseif foco=='g' and k=='brilho' then v=v*.55 end; O[k]=O[k]+(v-O[k])*math.min(1,e*(k=='abre' and 6.5 or k=='vol' and 5 or k=='queb' and 7 or 3)) end
  mx=math.min(1,mx+e*9); local am=Q.amp+((ms-ultO<300) and .75 or 0); O.amp=O.amp+(am-O.amp)*math.min(1,e*14)
  if shaderOn and bar>10.9 and bar<80.5 then runHaxeFunction('ondU',{ms/1000+.0001,O.abre+.00001,O.amp+.00001,O.vol+.00001,O.queb+.00001,ca+.0001,cb+.0001,mx+.00001,O.brilho*(modo==2 and 1.45 or modo==1 and 1.2 or 1)+.00001,O.dx+.00001,O.r+.00001,O.g+.00001,O.b+.00001,mis+.00001,fundo+.00001,modo+.00001}) end
  if medT then local hp=getHealth()/2; local cor=gente=='ela' and 'FF8AD0' or 'FFFFFF'; local vz=math.max(0,1-(ms-math.max(ultG,ultO))/420); for i=1,MED do local on=(i-.5)/MED<=hp; local h=.16+(on and (.22+.62*vz)*math.abs(math.sin(i*1.9+ms/90)*math.sin(i*.37+ms/310)) or 0); setProperty('md'..i..'.scale.y',h); setProperty('md'..i..'.y',(downscroll and 44 or 640)); setProperty('md'..i..'.color',getColorFromHex(on and cor or '3A3A42')) end end
  local sx=getPropertyFromGroup('playerStrums',0,'x') or 732; setProperty('rat.x',sx); setProperty('rat.y',downscroll and 540 or 168)
  zo=zo+(zoA-zo)*math.min(1,e*1.2); local b=(bar>=20 and bar<35 or bar>=60 and bar<75) and math.max(0,1-(bar*4%1)*3)*.010 or 0; setProperty('camGame.zoom',zo+b); setProperty('camGame.scroll.x',0); setProperty('camGame.scroll.y',0)
end
function onTimerCompleted(n) if n=='dv' and bar<43.4 then dia(true) end; if n=='volta' then setProperty('opponentVocals.volume',1) end end
function onEndSong()
  if not botPlay and not pagou and not getProperty('practiceMode') then pagou=true
    local a=rating or 0; local g=(a>=.95 and 150) or (a>=.90 and 110) or (a>=.80 and 70) or 30; g=math.floor(g*(difficultyName=='Easy' and .5 or (difficultyName=='Hard' and 1.5 or 1))); if misses==0 and hits>20 then g=g+30; unlockAchievement('sub_admin') end
    setDataFromSave('substitute','rbx',(tonumber(getDataFromSave('substitute','rbx',0)) or 0)+g); setDataFromSave('substitute','amihim',true); flushSaveData('substitute')
    if not foi then runHaxeCode("import backend.Highscore; import backend.Song; Highscore.saveScore(Song.loadedSongName, game.songScore, PlayState.storyDifficulty, game.ratingPercent); return null;") end end
  if not foi then foi=true; loadSong('Server Lobby',1); return Function_Stop end
end
function onDestroy() setPropertyFromClass('openfl.Lib','application.window.title','SUBSTITUTE') end
