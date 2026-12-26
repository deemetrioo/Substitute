-- gerado por faz_legenda.py: falas por cima dos videos, no idioma escolhido
local T={en={c='still online',z='TO BE CONTINUED',p='Part',o='Owner: nobody',b1='It\'s just... a part.',b2='And parts can be DELETED.',l='left the game',v='SURVIVED',sc='Score',mi='Misses',e='THE END',de='De...',le='De... LETE.'},
pt={c='ainda online',z='CONTINUA...',p='Peça',o='Dono: ninguém',b1='É só... uma peça.',b2='E peças podem ser DELETADAS.',l='saiu do jogo',v='SOBREVIVEU',sc='Pontos',mi='Erros',e='FIM'},
es={c='sigue en línea',z='CONTINUARÁ...',p='Pieza',o='Dueño: nadie',b1='Es solo... una pieza.',b2='Y las piezas se pueden BORRAR.',l='salió del juego',v='SOBREVIVIÓ',sc='Puntos',mi='Fallos',e='FIN'},
fr={c='encore en ligne',z='À SUIVRE...',p='Pièce',o='Propriétaire : personne',b1='Ce n\'est... qu\'une pièce.',b2='Et une pièce, ça se SUPPRIME.',l='a quitté la partie',v='A SURVÉCU',sc='Score',mi='Ratés',e='FIN'},
de={c='noch online',z='FORTSETZUNG FOLGT',p='Teil',o='Besitzer: niemand',b1='Es ist nur... ein Teil.',b2='Und Teile kann man LÖSCHEN.',l='hat das Spiel verlassen',v='ÜBERLEBT',sc='Punkte',mi='Fehler',e='ENDE'},
it={c='ancora online',z='CONTINUA...',p='Pezzo',o='Proprietario: nessuno',b1='È solo... un pezzo.',b2='E i pezzi si possono CANCELLARE.',l='ha lasciato il gioco',v='SOPRAVVISSUTO',sc='Punti',mi='Errori',e='FINE'},
ru={c='ещё в сети',z='ПРОДОЛЖЕНИЕ СЛЕДУЕТ',p='Деталь',o='Владелец: никто',b1='Это просто... деталь.',b2='А детали можно УДАЛИТЬ.',l='вышел из игры',v='ВЫЖИЛ',sc='Счёт',mi='Промахи',e='КОНЕЦ'}}
local LET={{f=9.000,{3.158,'I '},{3.553,'wear '},{4.342,'the '},{4.737,'fa'},{5.921,'ces '},{6.316,'of '},{7.105,'your '},{7.500,'friends'}},{f=15.316,{9.474,'I '},{9.868,'use '},{10.658,'the '},{11.053,'voice '},{12.237,'you '},{12.632,'used '},{13.421,'to '},{13.816,'know'}},{f=21.632,{15.789,'You '},{16.184,'wear '},{16.974,'their '},{17.368,'fa'},{18.158,'ces, '},{18.553,'wear '},{19.342,'their '},{19.737,'names'}},{f=27.947,{22.105,'But '},{22.895,'you '},{23.289,'are '},{24.079,'not '},{24.474,'my '},{25.263,'friends'}}}
local TRA={pt={'Eu uso o rosto dos teus amigos','Eu uso a voz que tu conhecia','Tu usa o rosto deles, usa o nome deles','Mas tu não é os meus amigos'},es={'Llevo las caras de tus amigos','Uso la voz que conocías','Llevas sus caras, llevas sus nombres','Pero no eres mis amigos'},fr={'Je porte les visages de tes amis','J\'utilise la voix que tu connaissais','Tu portes leurs visages, tu portes leurs noms','Mais tu n\'es pas mes amis'},de={'Ich trage die Gesichter deiner Freunde','Ich nutze die Stimme, die du kanntest','Du trägst ihre Gesichter, trägst ihre Namen','Aber du bist nicht meine Freunde'},it={'Indosso i volti dei tuoi amici','Uso la voce che conoscevi','Indossi i loro volti, indossi i loro nomi','Ma tu non sei i miei amici'},ru={'Я ношу лица твоих друзей','Я говорю голосом, который ты знал','Ты носишь их лица, носишь их имена','Но ты не мои друзья'}}
local TDE,TLE,S3,S4,TX,TQ=30.021,31.121,10.583,20.500,3.100,5.300
local EX,EY,BX,BY=329,173,651,214
local L='en'
local nome,tm=nil,0
local tem={}
local function t(k) return (T[L] and T[L][k]) or T.en[k] end
local function cam(k) runHaxeCode("var o=game.getLuaObject('"..k.."'); if(o!=null){ o.cameras=[FlxG.cameras.list[FlxG.cameras.list.length-1]]; game.remove(o,true); game.add(o); }") end
local function some(k) if tem[k]=='t' then removeLuaText(k,true) elseif tem[k] then removeLuaSprite(k,true) end; tem[k]=nil end
local function texto(k,s,x,y,sz,w,al,cor,bd,ft)
  if not tem[k] then makeLuaText(k,s,w,x,y); setTextFont(k,ft or 'roblox.ttf'); setTextSize(k,sz); setTextAlignment(k,al); setTextBorder(k,bd or 0,'000000'); setProperty(k..'.antialiasing',true); addLuaText(k,true); cam(k); tem[k]='t' end
  setTextString(k,s); setTextColor(k,cor)
end
local function figura(k,f,x,y) if tem[k] then return end; makeLuaSprite(k,f,x,y); setProperty(k..'.antialiasing',true); addLuaSprite(k,true); cam(k); tem[k]='s' end
local function limpa() for k in pairs(tem) do some(k) end; tem={} end
function onCreate()
  local mp={['English']='en',['Português']='pt',['Español']='es',['Français']='fr',['Deutsch']='de',['Italiano']='it',['Русский']='ru'}; L=mp[getModSetting('language')] or 'en'
  runHaxeCode([[ function vidT(){ var v=game.videoCutscene; if(v==null||v.videoSprite==null||v.videoSprite.bitmap==null||!v.videoSprite.bitmap.isPlaying) return -1.0; return Std.parseFloat(Std.string(v.videoSprite.bitmap.time))/1000; } ]])
end
local VID={['Voice Call']='s1',['Hold On']='s2',['Delete']='s3',['DELETE']='s3'}
function legendaVideo(n) nome=n; tm=-.001; limpa() end
local function s3()
  local u=tm-S3
  if u>4.62 and u<5.50 then figura('lg_e','subst/etiqueta',EX,EY); texto('lg_1',t('p'),EX+13,EY+8,25,290,'left','FFFFFF'); texto('lg_2',t('o'),EX+13,EY+45,19,290,'left','FF8C78') else some('lg_1'); some('lg_2'); some('lg_e') end
  local s,k; if u>5.95 and u<7.20 then s=t('b1'); k=u-5.95 elseif u>7.35 and u<8.6 then s=t('b2'); k=u-7.35 end
  if s then local bx=math.min(math.max(BX-260,20),740); figura('lg_b','subst/balao',bx,BY-70); local cn=0; local fim=#s; local q=math.floor(math.max(0,k-.10)*30); for i=1,#s do local b=s:byte(i); if b<128 or b>=192 then cn=cn+1; if cn>q then fim=i-1; break end end end; texto('lg_t',s:sub(1,fim),bx+10,BY-54,28,500,'center','141414') else some('lg_t'); some('lg_b') end
end
local function del()
  local s,tr,c='','','FFFFFF'
  for i,l in ipairs(LET) do if tm>=l[1][1] and tm<l.f then for _,p in ipairs(l) do if tm>=p[1] then s=s..p[2] end end; c=i<3 and 'FF463C' or 'FFFFFF'; if L~='en' then tr=TRA[L][i] end end end
  if tm>=TDE and tm<TLE then s=T.en.de elseif tm>=TLE and tm<TLE+1.2 then s=T.en.le end
  if s~='' then texto('lg_t',s,90,590,46,1100,'center',c,3); if tr~='' then texto('lg_2',tr,90,650,25,1100,'center','D8D8D8',2) else some('lg_2') end else some('lg_t'); some('lg_2') end
end
local function fim()
  local u=tm-S4; local x0,xr=83,531
  if u<.45 or u>7.70 then if tem.lg_l then limpa() end; return end
  if not tem.lg_l then makeLuaSprite('lg_l',nil,x0,131); makeGraphic('lg_l',xr-x0,2,'FFFFFF'); addLuaSprite('lg_l',true); cam('lg_l'); tem.lg_l='s' end
  for i,v in ipairs({{'GhostyRafa'},{'Tetxxs'},{'KCMGCM'},{'Estefv666'}}) do if u>.25+.30*i+(i==4 and .35 or 0) then local c=i==4 and 'FFFFFF' or '787878'; local y=144+(i-1)*45; texto('lg_n'..i,v[1],x0,y,27,300,'left',c); texto('lg_m'..i,i==4 and t('v') or t('l'),xr-360,y,27,360,'right',c) end end
  local pt=(tonumber(getPropertyFromClass('states.PlayState','campaignScore')) or 0)+(score or 0); local er=(tonumber(getPropertyFromClass('states.PlayState','campaignMisses')) or 0)+(misses or 0)
  if u>2.15 then texto('lg_s1',t('sc'),x0,403,23,300,'left','FFFFFF'); texto('lg_s2',tostring(math.floor(pt)),xr-300,403,23,300,'right','FFFFFF') end
  if u>2.35 then texto('lg_e1',t('mi'),x0,438,23,300,'left','FFFFFF'); texto('lg_e2',tostring(math.floor(er)),xr-300,438,23,300,'right','FFFFFF') end
  if u>TX then texto('lg_f',t('e')..(u>TQ and '?' or ''),x0,504,61,620,'left','FFFFFF') end
end
local ps=nil
function placarSemana() ps=0; texto('lg_fd','',0,0,10,10,'left','000000'); makeLuaSprite('lg_k',nil,-40,-40); makeGraphic('lg_k',1360,800,'000000'); addLuaSprite('lg_k',true); cam('lg_k'); tem.lg_k='s' end
local function semana1(e)
  ps=ps+e; local u=ps; local x0,xr=330,950
  if not tem.lg_l and u>.4 then makeLuaSprite('lg_l',nil,x0,150); makeGraphic('lg_l',xr-x0,2,'FFFFFF'); addLuaSprite('lg_l',true); cam('lg_l'); tem.lg_l='s' end
  for i,v in ipairs({{'GhostyRafa'},{'Tetxxs'},{'KCMGCM',1},{'Estefv666',1}}) do if u>.3+.35*i then local c=v[2] and 'FFFFFF' or '787878'; local y=168+(i-1)*46; texto('lg_n'..i,v[1],x0,y,28,300,'left',c); texto('lg_m'..i,v[2] and t('c') or t('l'),xr-360,y,28,360,'right',c) end end
  local pt=(tonumber(getPropertyFromClass('states.PlayState','campaignScore')) or 0)+(score or 0); local er=(tonumber(getPropertyFromClass('states.PlayState','campaignMisses')) or 0)+(misses or 0)
  if u>2.1 then texto('lg_s1',t('sc'),x0,392,25,300,'left','FFFFFF'); texto('lg_s2',tostring(math.floor(pt)),xr-300,392,25,300,'right','FFFFFF') end
  if u>2.4 then texto('lg_e1',t('mi'),x0,430,25,300,'left','FFFFFF'); texto('lg_e2',tostring(math.floor(er)),xr-300,430,25,300,'right','FFFFFF') end
  if u>3.2 then texto('lg_f',t('z'),0,540,44,1280,'center','FFFFFF') end
  if u>8.5 or (u>1 and keyJustPressed('accept')) then ps=nil; endSong() end
end
function onUpdatePost(e)
  if ps then semana1(e); return end
  if not nome then return end
  local v=tonumber(runHaxeFunction('vidT',{})) or -1
  if v<0 then if tm>1 then nome=nil; limpa() end; return end
  tm=tm+e; if math.abs(v-tm)>.30 then tm=v end
  if nome=='subst_8' then s3() elseif nome=='subst_9' then tm=tm+1.583; del(); tm=tm-1.583 elseif nome=='subst_10' then fim() end
end
