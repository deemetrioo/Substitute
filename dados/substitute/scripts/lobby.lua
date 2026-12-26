luaDebugMode=false
-- SUBSTITUTE menu: a round plaza. The signs stand in a circle around you.
local on=false
local pula=false
local L='en'
local T={en={sel='ARROWS or MOUSE  look around      ENTER or CLICK  open      ESC  leave',vol='ESC  back',wk={'WEEK 1','WEEK 2'},wn={'FRIENDLY SERVER','SUBSTITUTE'},soon='COMING SOON',diff='DIFFICULTY',start='START',opt={'GAME OPTIONS','LANGUAGE','LOW QUALITY'},on='ON',off='OFF',empty='1 player online',full='4/4 players online',semd='LEFT / RIGHT  week      UP / DOWN  difficulty      ENTER  play      ESC  back',got='EARNED',own='OWNED',eq='EQUIPPED',poor='NOT ENOUGH ROBUX',gold='GOLDEN ARROWS',shd='LEFT / RIGHT  look      ENTER  buy / equip      ESC  back'},
pt={sel='SETAS ou MOUSE  olhar em volta      ENTER ou CLIQUE  abrir      ESC  sair',vol='ESC  voltar',wk={'SEMANA 1','SEMANA 2'},wn={'SERVIDOR AMIGO','SUBSTITUTO'},soon='EM BREVE',diff='DIFICULDADE',start='COMEÇAR',opt={'OPÇÕES DO JOGO','IDIOMA','PC FRACO'},on='SIM',off='NÃO',empty='1 jogador online',full='4/4 jogadores online',semd='ESQ / DIR  semana      CIMA / BAIXO  dificuldade      ENTER  jogar      ESC  voltar',got='GANHOU',own='COMPRADO',eq='EQUIPADO',poor='ROBUX INSUFICIENTE',gold='SETAS DE OURO',shd='ESQ / DIR  olhar      ENTER  comprar / equipar      ESC  voltar'},
es={sel='FLECHAS o RATÓN  mirar      ENTER o CLIC  abrir      ESC  salir',vol='ESC  volver',wk={'SEMANA 1','SEMANA 2'},wn={'SERVIDOR AMIGO','SUSTITUTO'},soon='PRÓXIMAMENTE',diff='DIFICULTAD',start='EMPEZAR',opt={'OPCIONES','IDIOMA','PC LENTO'},on='SÍ',off='NO',empty='1 jugador en línea',full='4/4 jugadores en línea',semd='IZQ / DER  semana      ARRIBA / ABAJO  dificultad      ENTER  jugar      ESC  volver',got='GANASTE',own='COMPRADO',eq='EQUIPADO',poor='ROBUX INSUFICIENTE',gold='FLECHAS DE ORO',shd='IZQ / DER  mirar      ENTER  comprar / equipar      ESC  volver'},
fr={sel='FLÈCHES ou SOURIS  regarder      ENTRÉE ou CLIC  ouvrir      ÉCHAP  quitter',vol='ÉCHAP  retour',wk={'SEMAINE 1','SEMAINE 2'},wn={'SERVEUR AMICAL','SUBSTITUT'},soon='BIENTÔT',opt={'OPTIONS DU JEU','LANGUE','PC LENT'},on='OUI',off='NON',empty='1 joueur en ligne',full='4/4 joueurs en ligne',semd='GAUCHE / DROITE  semaine      HAUT / BAS  difficulté      ENTRÉE  jouer      ÉCHAP  retour',got='GAGNÉ',own='ACHETÉ',eq='ÉQUIPÉ',poor='PAS ASSEZ DE ROBUX',gold='FLÈCHES EN OR',shd='GAUCHE / DROITE  voir      ENTRÉE  acheter / équiper      ÉCHAP  retour'},
ru={sel='СТРЕЛКИ или МЫШЬ  смотреть      ENTER или КЛИК  открыть      ESC  выйти',vol='ESC  назад',wk={'НЕДЕЛЯ 1','НЕДЕЛЯ 2'},wn={'ДРУЖЕСКИЙ СЕРВЕР','ПОДМЕНА'},soon='СКОРО',opt={'НАСТРОЙКИ ИГРЫ','ЯЗЫК','СЛАБЫЙ ПК'},on='ДА',off='НЕТ',empty='1 игрок онлайн',full='4/4 игроков онлайн',semd='ВЛЕВО / ВПРАВО  неделя      ВВЕРХ / ВНИЗ  сложность      ENTER  играть      ESC  назад',got='ПОЛУЧЕНО',own='КУПЛЕНО',eq='НАДЕТО',poor='НЕ ХВАТАЕТ ROBUX',gold='ЗОЛОТЫЕ СТРЕЛКИ',shd='ВЛЕВО / ВПРАВО  смотреть      ENTER  купить / надеть      ESC  назад'},
de={sel='PFEILE oder MAUS  umsehen      ENTER oder KLICK  öffnen      ESC  verlassen',vol='ESC  zurück',wk={'WOCHE 1','WOCHE 2'},wn={'NETTER SERVER','SUBSTITUTE'},soon='BALD',opt={'SPIELOPTIONEN','SPRACHE','LANGSAMER PC'},on='AN',off='AUS',empty='1 Spieler online',full='4/4 Spieler online',semd='LINKS / RECHTS  Woche      HOCH / RUNTER  Schwierigkeit      ENTER  spielen      ESC  zurück',got='VERDIENT',own='GEKAUFT',eq='AUSGERÜSTET',poor='NICHT GENUG ROBUX',gold='GOLDENE PFEILE',shd='LINKS / RECHTS  ansehen      ENTER  kaufen / ausrüsten      ESC  zurück'},
it={sel='FRECCE o MOUSE  guardati intorno      INVIO o CLIC  apri      ESC  esci',vol='ESC  indietro',wk={'SETTIMANA 1','SETTIMANA 2'},wn={'SERVER AMICO','SOSTITUTO'},soon='IN ARRIVO',opt={'OPZIONI','LINGUA','PC LENTO'},on='SÌ',off='NO',empty='1 giocatore online',full='4/4 giocatori online',semd='SINISTRA / DESTRA  settimana      SU / GIÙ  difficoltà      INVIO  gioca      ESC  indietro',got='GUADAGNATI',own='COMPRATO',eq='IN USO',poor='ROBUX INSUFFICIENTI',gold='FRECCE D\'ORO',shd='SINISTRA / DESTRA  guarda      INVIO  compra / usa      ESC  indietro'}}
for k,v in pairs({en={dep="LORE",glass="GLASS ARROWS",fph="ARROWS  choose      Q / E  difficulty      ENTER  play      ESC  back",fun="Songs with no story, just for fun.",best="BEST",rate="RATING",songs="SONGS",shd="ARROWS  look      ENTER  buy / equip      ESC  leave"},
pt={dep="LORE",glass="SETAS DE VIDRO",fph="SETAS  escolher      Q / E  dificuldade      ENTER  jogar      ESC  voltar",fun="Músicas sem história, só pra se divertir.",best="RECORDE",rate="PRECISÃO",songs="MÚSICAS",shd="SETAS  olhar      ENTER  comprar / equipar      ESC  sair"},
es={dep="LORE",glass="FLECHAS DE VIDRIO",fph="FLECHAS  elegir      Q / E  dificultad      ENTER  jugar      ESC  volver",fun="Canciones sin historia, solo por diversión.",best="RÉCORD",rate="PRECISIÓN",songs="CANCIONES",shd="FLECHAS  mirar      ENTER  comprar / equipar      ESC  salir"},
fr={dep="LORE",glass="FLÈCHES EN VERRE",fph="FLÈCHES  choisir      Q / E  difficulté      ENTRÉE  jouer      ÉCHAP  retour",fun="Des chansons sans histoire, juste pour rire.",best="RECORD",rate="PRÉCISION",songs="CHANSONS",shd="FLÈCHES  voir      ENTRÉE  acheter / équiper      ÉCHAP  sortir"},
ru={dep="LORE",glass="СТЕКЛО",fph="СТРЕЛКИ  выбор      Q / E  сложность      ENTER  играть      ESC  назад",fun="Песни без сюжета, просто для веселья.",best="РЕКОРД",rate="ТОЧНОСТЬ",songs="ПЕСНИ",shd="СТРЕЛКИ  смотреть      ENTER  купить / надеть      ESC  выйти"},
de={dep="LORE",glass="GLASPFEILE",fph="PFEILE  wählen      Q / E  Schwierigkeit      ENTER  spielen      ESC  zurück",fun="Lieder ohne Geschichte, nur zum Spaß.",best="REKORD",rate="GENAUIGKEIT",songs="LIEDER",shd="PFEILE  ansehen      ENTER  kaufen / ausrüsten      ESC  verlassen"},
it={dep="LORE",glass="FRECCE DI VETRO",fph="FRECCE  scegli      Q / E  difficoltà      INVIO  gioca      ESC  indietro",fun="Canzoni senza storia, solo per divertirsi.",best="RECORD",rate="PRECISIONE",songs="CANZONI",shd="FRECCE  guarda      INVIO  compra / usa      ESC  esci"}}) do for a,b in pairs(v) do T[k][a]=b end end
for k,v in pairs({en={c2="CONTROLLER 2",req="Finish Week 2 to unlock",v_oi2="he used to bring me these. he thought they were gifts.",xad="CHESS BOARD",v_xadrez="a man made of stone left it here to pay for his drinks.",v_song2="he is at the bar right now. go sit down.",mask="CRACKED MASK",deck="OLD DECK",unl="Buy \"%s\" in the shop to unlock",v_oi="take your time. i have plenty.",v_controle="it was his gift. nobody has held the second one since.",v_mascara="not for sale yet. he still looks for that face.",v_baralho="five seats. someone always arrives late.",v_ouro="shiny. he used to like shiny things.",v_vidro="careful. it breaks from the inside.",v_x="not ready yet. come back later.",v_song="he left a song in it. go listen.",v_skin="it looks good on you.",v_poor="you need more robux. go play.",v_own="that one is already yours."},
pt={c2="CONTROLE 2",req="Termine a semana 2 para liberar",v_oi2="ele que me trazia isso. achava que era presente.",xad="XADREZ",v_xadrez="um homem de pedra deixou aqui pra pagar a conta do bar.",v_song2="ele tá no bar agora. vai lá e senta.",mask="MÁSCARA RACHADA",deck="BARALHO VELHO",unl="Compre \"%s\" na loja para liberar",v_oi="pode olhar com calma. tempo eu tenho.",v_controle="foi presente dele. ninguém mais segurou o segundo.",v_mascara="ainda não vendo. ele continua procurando esse rosto.",v_baralho="cinco lugares. sempre tem alguém que chega atrasado.",v_ouro="brilha. ele gostava de coisa que brilha.",v_vidro="cuidado. ela quebra de dentro pra fora.",v_x="ainda não tá pronto. volta depois.",v_song="ele deixou uma música aí dentro. vai ouvir.",v_skin="combinou com você.",v_poor="falta robux. vai jogar um pouco.",v_own="esse já é seu."},
es={c2="MANDO 2",req="Termina la semana 2 para desbloquear",v_oi2="él me traía estas cosas. creía que eran regalos.",xad="AJEDREZ",v_xadrez="un hombre de piedra lo dejó para pagar sus bebidas.",v_song2="está en el bar ahora. ve y siéntate.",mask="MÁSCARA ROTA",deck="BARAJA VIEJA",unl="Compra \"%s\" en la tienda",v_oi="mira con calma. tiempo me sobra.",v_controle="fue su regalo. nadie más tomó el segundo.",v_mascara="aún no se vende. él sigue buscando esa cara.",v_baralho="cinco asientos. siempre alguien llega tarde.",v_ouro="brilla. a él le gustaba lo que brilla.",v_vidro="cuidado. se rompe desde dentro.",v_x="aún no está listo. vuelve luego.",v_song="dejó una canción ahí dentro. ve a oírla.",v_skin="te queda bien.",v_poor="te faltan robux. ve a jugar.",v_own="ese ya es tuyo."},
fr={c2="MANETTE 2",req="Termine la semaine 2 pour débloquer",v_oi2="il m'apportait tout ça. il croyait faire des cadeaux.",xad="ÉCHIQUIER",v_xadrez="un homme de pierre l'a laissé pour payer ses verres.",v_song2="il est au bar en ce moment. va t'asseoir.",mask="MASQUE FÊLÉ",deck="VIEUX JEU",unl="Achète \"%s\" dans la boutique",v_oi="prends ton temps. moi, j'en ai.",v_controle="c'était son cadeau. personne n'a repris la deuxième.",v_mascara="pas encore à vendre. il cherche toujours ce visage.",v_baralho="cinq places. quelqu'un arrive toujours en retard.",v_ouro="ça brille. il aimait ce qui brille.",v_vidro="attention. ça casse de l'intérieur.",v_x="pas encore prêt. reviens plus tard.",v_song="il a laissé une chanson dedans. va l'écouter.",v_skin="ça te va bien.",v_poor="il te manque des robux. va jouer.",v_own="celui-là est déjà à toi."},
de={c2="CONTROLLER 2",req="Beende Woche 2 zum Freischalten",v_oi2="er brachte mir das alles. er hielt es für Geschenke.",xad="SCHACHBRETT",v_xadrez="ein Mann aus Stein ließ es hier, um zu zahlen.",v_song2="er sitzt gerade in der Bar. setz dich dazu.",mask="RISSIGE MASKE",deck="ALTE KARTEN",unl="Kaufe \"%s\" im Shop",v_oi="lass dir Zeit. ich habe genug.",v_controle="sein Geschenk. den zweiten hielt seitdem niemand.",v_mascara="noch nicht zu kaufen. er sucht dieses Gesicht noch.",v_baralho="fünf Plätze. einer kommt immer zu spät.",v_ouro="glänzt. er mochte glänzende Dinge.",v_vidro="vorsicht. es bricht von innen.",v_x="noch nicht fertig. komm später wieder.",v_song="er hat ein Lied darin gelassen. hör es dir an.",v_skin="steht dir gut.",v_poor="dir fehlen Robux. geh spielen.",v_own="das gehört dir schon."},
it={c2="CONTROLLER 2",req="Finisci la settimana 2 per sbloccare",v_oi2="me le portava lui. credeva fossero regali.",xad="SCACCHIERA",v_xadrez="un uomo di pietra l'ha lasciata per pagare da bere.",v_song2="è al bar adesso. vai a sederti.",mask="MASCHERA ROTTA",deck="VECCHIO MAZZO",unl="Compra \"%s\" nel negozio",v_oi="guarda con calma. io ho tempo.",v_controle="era un suo regalo. nessuno ha più preso il secondo.",v_mascara="non ancora in vendita. lui cerca ancora quel volto.",v_baralho="cinque posti. qualcuno arriva sempre tardi.",v_ouro="brilla. a lui piaceva ciò che brilla.",v_vidro="attento. si rompe dall'interno.",v_x="non è pronto. torna più tardi.",v_song="ci ha lasciato una canzone. vai ad ascoltarla.",v_skin="ti sta bene.",v_poor="ti mancano robux. vai a giocare.",v_own="quello è già tuo."},
ru={c2="ДЖОЙСТИК 2",req="Пройди неделю 2, чтобы открыть",v_oi2="это он приносил. думал, что это подарки.",xad="ШАХМАТЫ",v_xadrez="каменный человек оставил их вместо платы за напитки.",v_song2="он сейчас в баре. иди и садись.",mask="МАСКА",deck="СТАРАЯ КОЛОДА",unl="Купи «%s» в магазине",v_oi="не спеши. времени у меня много.",v_controle="это его подарок. второй с тех пор никто не держал.",v_mascara="пока не продаётся. он всё ещё ищет это лицо.",v_baralho="пять мест. кто-то всегда опаздывает.",v_ouro="блестит. он любил блестящее.",v_vidro="осторожно. оно бьётся изнутри.",v_x="ещё не готово. приходи позже.",v_song="он оставил внутри песню. послушай.",v_skin="тебе идёт.",v_poor="не хватает robux. иди поиграй.",v_own="это уже твоё."}}) do for a,b in pairs(v) do T[k][a]=b end end
fimS2=false -- terminou a semana 2
TOQ=buildTarget=='android' or buildTarget=='ios' or os.getenv('SUBST_TOQUE')=='1'
if TOQ then -- no celular as dicas viram os botoes da tela
  for k,v in pairs({en={'look around','open','back','choose','difficulty','play'},pt={'olhar em volta','abrir','voltar','escolher','dificuldade','jogar'},es={'mirar','abrir','volver','elegir','dificultad','jugar'},fr={'regarder','ouvrir','retour','choisir','difficulté','jouer'},it={'guardare','aprire','indietro','scegliere','difficoltà','gioca'},de={'umsehen','öffnen','zurück','wählen','Schwierigkeit','spielen'},ru={'смотреть','открыть','назад','выбор','сложность','играть'}}) do if T[k] then
    T[k].sel='<  >  '..v[1]..'      A  '..v[2]..'      B  '..v[3]; T[k].semd='<  >  '..({en='week',pt='semana',es='semana',fr='semaine',it='settimana',de='Woche',ru='неделя'})[k]..'      ^  v  '..v[5]..'      A  '..v[6]..'      B  '..v[3]; T[k].shd='<  >  '..v[4]..'      A  '..({en='buy / equip',pt='comprar / equipar',es='comprar / equipar',fr='acheter / équiper',it='compra / usa',de='kaufen / ausrüsten',ru='купить / надеть'})[k]..'      B  '..v[3]; T[k].vol='A  '..v[2]..'      B  '..v[3]; T[k].fph='<  >  '..v[4]..'      Q  E  '..v[5]..'      A  '..v[6]..'      B  '..v[3] end end
end
local function t(k) return (T[L] or T.en)[k] end
local ID={'play','ach','conf','shop','songs'} -- sentido horario, 72 graus cada
local AM={songs='steph',ach='kaua',conf='raf'}
local PG=20 -- pixels por grau
local BR={songs='4FB0FF',play='6CF06C',ach='FFE27A',conf='FF7A6A',shop='C58CFF'}
local cur=1
local ang,angA=0,0
local zo,zoA=1,1
local baixo,baixoA=0,0
local figA=1
local fig=1
local aberta=false
local linhas={}   -- itens clicaveis {tag,y,acao}
local si=1
local dif=1
local DIFS={'Normal','Hard'}
-- freeplay: {musica, nome na tela, icone, quantos ainda estao jogando}
for k,v in pairs({en={v_sg1="the last thing he typed was 'brb'. they called me the next day.",v_sg2="he can't copy a face he can't see. so i keep mine covered.",v_sg3="that hammer was his. he hid it for me. i was never brave enough.",v_sg4="anyone who says 'brb' never leaves. he makes sure of it.",v_please="please don't buy this one. i'm begging you.",fan="FUN",i_flor="FLOWER",i_fita="OLD TAPE",i_botao="RED BUTTON",i_chapeu="HIS HAT",v_flor="someone left this on a grave. smell it.",v_fita="you can watch it. just don't pause.",v_mascara="he still looks for that face. don't wear it.",v_botao="press it and four new players show up.",v_chapeu="i can't believe you really bought it. please play it quietly.",v_last="finish every song first. then we talk about this one.",v_req="it's not for you yet. finish what you started.",pg1="SONGS",pg2="ARROWS",pgh="Q / E  shelf"},
pt={v_sg1="a última coisa que ele digitou foi 'já volto'. me ligaram no dia seguinte.",v_sg2="ele não copia um rosto que não vê. por isso eu cubro o meu.",v_sg3="aquele martelo era dele. ele escondeu pra mim. eu nunca tive coragem.",v_sg4="quem diz 'já volto' nunca vai embora. ele cuida disso.",v_please="não compra esse não. eu tô te implorando.",fan="FUN",i_flor="FLOR",i_fita="FITA VELHA",i_botao="BOTÃO VERMELHO",i_chapeu="CHAPÉU DELE",v_flor="deixaram isso num túmulo. sente o cheiro.",v_fita="pode assistir. só não aperta o pause.",v_mascara="ele ainda procura esse rosto. não coloca.",v_botao="aperta e aparecem quatro jogadores novos.",v_chapeu="não acredito que você comprou mesmo. toca baixinho, por favor.",v_last="termina todas as músicas primeiro. aí a gente conversa sobre esse.",v_req="esse ainda não é pra você. termina o que começou.",pg1="MÚSICAS",pg2="SETAS",pgh="Q / E  prateleira"},
es={v_sg1="lo último que escribió fue 'ya vuelvo'. me llamaron al día siguiente.",v_sg2="no puede copiar una cara que no ve. por eso cubro la mía.",v_sg3="ese martillo era suyo. lo escondió para mí. nunca tuve el valor.",v_sg4="quien dice 'ya vuelvo' nunca se va. él se encarga.",v_please="no compres ese. te lo ruego.",fan="FUN",i_flor="FLOR",i_fita="CINTA VIEJA",i_botao="BOTÓN ROJO",i_chapeu="SU SOMBRERO",v_flor="dejaron esto en una tumba. huélela.",v_fita="puedes verla. pero no la pauses.",v_mascara="él aún busca ese rostro. no te la pongas.",v_botao="apriétalo y aparecen cuatro jugadores nuevos.",v_chapeu="no puedo creer que lo compraste. ponla bajito, por favor.",v_last="termina todas las canciones primero. luego hablamos de este.",v_req="aún no es para ti. termina lo que empezaste.",pg1="CANCIONES",pg2="FLECHAS",pgh="Q / E  estante"},
fr={v_sg1="son dernier message était 'je reviens'. on m'a appelée le lendemain.",v_sg2="il ne copie pas un visage qu'il ne voit pas. alors je cache le mien.",v_sg3="ce marteau était à lui. il l'a caché pour moi. je n'ai jamais osé.",v_sg4="qui dit 'je reviens' ne part jamais. il y veille.",v_please="n'achète pas celui-là. je t'en supplie.",fan="FUN",i_flor="FLEUR",i_fita="VIEILLE CASSETTE",i_botao="BOUTON ROUGE",i_chapeu="SON CHAPEAU",v_flor="on l'a laissée sur une tombe. sens-la.",v_fita="tu peux la regarder. mais sans pause.",v_mascara="il cherche encore ce visage. ne le porte pas.",v_botao="appuie, et quatre nouveaux joueurs arrivent.",v_chapeu="tu l'as vraiment acheté. joue-la tout bas, pitié.",v_last="finis d'abord toutes les chansons. après, on parlera de celui-là.",v_req="pas encore pour toi. finis ce que tu as commencé.",pg1="CHANSONS",pg2="FLÈCHES",pgh="Q / E  étagère"},
de={v_sg1="das letzte, was er schrieb, war 'bin gleich da'. am nächsten Tag riefen sie an.",v_sg2="er kopiert kein Gesicht, das er nicht sieht. darum verdecke ich meins.",v_sg3="der Hammer war seiner. er hat ihn für mich versteckt. ich traute mich nie.",v_sg4="wer 'bin gleich da' sagt, geht nie. dafür sorgt er.",v_please="kauf das nicht. ich flehe dich an.",fan="FUN",i_flor="BLUME",i_fita="ALTES BAND",i_botao="ROTER KNOPF",i_chapeu="SEIN HUT",v_flor="das lag auf einem grab. riech mal.",v_fita="du darfst es ansehen. aber nicht pausieren.",v_mascara="er sucht dieses gesicht noch. setz sie nicht auf.",v_botao="drück ihn, dann kommen vier neue spieler.",v_chapeu="du hast es echt gekauft. spiel es bitte leise.",v_last="beende erst alle Songs. dann reden wir über das hier.",v_req="noch nicht für dich. bring es erst zu ende.",pg1="LIEDER",pg2="PFEILE",pgh="Q / E  regal"},
it={v_sg1="l'ultima cosa che scrisse fu 'torno subito'. mi chiamarono il giorno dopo.",v_sg2="non copia un volto che non vede. per questo copro il mio.",v_sg3="quel martello era suo. l'ha nascosto per me. non ho mai avuto il coraggio.",v_sg4="chi dice 'torno subito' non se ne va mai. ci pensa lui.",v_please="non comprare quello. ti supplico.",fan="FUN",i_flor="FIORE",i_fita="VECCHIA CASSETTA",i_botao="PULSANTE ROSSO",i_chapeu="IL SUO CAPPELLO",v_flor="era su una tomba. annusalo.",v_fita="puoi guardarla. ma non metterla in pausa.",v_mascara="cerca ancora quel volto. non indossarla.",v_botao="premilo e arrivano quattro nuovi giocatori.",v_chapeu="l'hai comprato davvero. suonala piano, ti prego.",v_last="finisci prima tutte le canzoni. poi parliamo di questo.",v_req="non è ancora per te. finisci ciò che hai iniziato.",pg1="CANZONI",pg2="FRECCE",pgh="Q / E  scaffale"},
ru={v_sg1="последнее, что он написал: 'я сейчас'. мне позвонили на следующий день.",v_sg2="он не копирует лицо, которого не видит. поэтому я прячу своё.",v_sg3="тот молоток был его. он спрятал его для меня. я так и не решилась.",v_sg4="кто пишет 'я сейчас', тот не уходит. он об этом заботится.",v_please="не покупай это. умоляю тебя.",fan="FUN",i_flor="ЦВЕТОК",i_fita="СТАРАЯ КАССЕТА",i_botao="КРАСНАЯ КНОПКА",i_chapeu="ЕГО ШЛЯПА",v_flor="это лежало на могиле. понюхай.",v_fita="можешь посмотреть. только без паузы.",v_mascara="он всё ещё ищет это лицо. не надевай.",v_botao="нажми, и придут четыре новых игрока.",v_chapeu="ты правда это купил. включай потише, прошу.",v_last="сначала пройди все песни. потом поговорим об этом.",v_req="это пока не для тебя. закончи начатое.",pg1="ПЕСНИ",pg2="СТРЕЛКИ",pgh="Q / E  полка"}}) do for a,b in pairs(v) do T[k][a]=b end end
local MUS={{'Normal Match','Normal Match','match','4'},{'Reconnected','Reconnected','recon','3'},{'Dont Leave',"Don't Leave",'leave','3'},{'Full Servers','Full Servers','servers','999+'},{'Voice Call','Voice Call','voice','2'},{'Hold On','Hold On','hold','2'},{'Delete','DELETE','delete','1'},{'Player 2','Player 2','player2','2',item='controle',n='c2'},{'Replay','Replay','replay','391',item='fita',n='i_fita',req='Delete'},{'Restart','Restart','restart','4',item='botao',n='i_botao',req='Delete'},{'Am I Him','Am I Him?','amihim','4',item='mascara',n='mask',req='Delete'},{'Good Game','Good Game','goodgame','1',item='flor',n='i_flor',req='Delete'},{'Nao Choras','Não Choras','chora','67',item='chapeu',n='i_chapeu'}}
local ANO={'2022','2022','2022','2022','2022','2022','2022','2010','2011','2018','2022','2022','67'}
local PRA={{1,4},{5,7},{8,12},{13,13}} -- prateleiras: semana 1, semana 2, lore, musicas de fa
local BAD={{'sub_met','You Met: The Substitute'},{'sub_breath',"Don't Breathe"},{'sub_week1','Still Connected'},{'sub_admin','ADMIN'},{'sub_oof','OOF'}}
local tm,entrou=0,0
local saindo=false
local mxa,mya=0,0
local function tex(tag,s,x,y,sz,w,al,cor) makeLuaText(tag,s,w or 0,x,y); setTextFont(tag,'roblox.ttf'); setTextSize(tag,sz); setTextAlignment(tag,al or 'left'); setTextColor(tag,cor or 'FFFFFF'); setTextBorder(tag,1.6,'000000'); setObjectCamera(tag,'other'); setProperty(tag..'.antialiasing',true); addLuaText(tag,true) end
local function extra(tag,char) runHaxeCode("import objects.Character; var c=new Character(0,0,'"..char.."');c.x=c.positionArray[0];c.y=c.positionArray[1];setVar('"..tag.."',c);game.add(c);") end
local function volt(a) return (a+180)%360-180 end
local function troca(q,ab) if q=='shop' then return end; setProperty('pan_'..q..'.visible',not ab); if luaSpriteExists('paa_'..q) then setProperty('paa_'..q..'.visible',ab) end end
local function jog(a,f) playAnim('jog',a,true); if f then jogT=.5 end end
local function escolhe(n,lado)
  if n==cur and entrou>0 then return end
  local d=lado or (volt((n-cur)*72)>0 and 1 or -1); cur=n; angA=angA+(entrou>0 and volt((n-1)*72-angA) or 0); playSound('scrollMenu',.6)
  if entrou>0 then jog(d>0 and 'dir' or 'esq',true); playSound('subst_vento',.28) end
  local a=AM[ID[n]]; if a then callMethod(a..'.playAnim',{'hey',true}); setProperty(a..'.specialAnim',true) end
end
local function limpa() for i=1,12 do removeLuaText('i'..i,true); removeLuaText('j'..i,true); if luaSpriteExists('g'..i) then removeLuaSprite('g'..i,true) end end; linhas={} end
local function item(i,s,y,ac,sz) tex('i'..i,s,290,y,sz or 34,700,'center'); setTextFont('i'..i,L=='ru' and 'roblox.ttf' or 'bungee.ttf'); linhas[#linhas+1]={'i'..i,y,ac,sz or 34} end
local function pinta() for i,l in ipairs(linhas) do setTextColor(l[1],i==si and BR[ID[cur]] or 'FFFFFF'); local k=i==si and 1.10 or 1; doTweenX(l[1]..'x',l[1]..'.scale',k,.12); doTweenY(l[1]..'y',l[1]..'.scale',k,.12) end end
local abre=0
local TJ={songs='2F7FE0',play='3FBF4A',ach='E8B92A',conf='D23A2A',shop='8A46D8',sangue='B01810'}
local tjN=0
local tjAc=nil
local function tjPoe(an) if luaSpriteExists('tj') then removeLuaSprite('tj',true) end; makeAnimatedLuaSprite('tj','subst/tijolos',0,0); addAnimationByPrefix('tj','entra','entra',24,false); addAnimationByPrefix('tj','sai','sai',24,false); playAnim('tj',an,true); scaleObject('tj',2,2); setObjectCamera('tj','other'); addLuaSprite('tj',true) end
function transicao(cor,meio) saindo=true; tjAc=meio; tjPoe('entra'); playSound('subst_vento',.8); for i=1,4 do runTimer('tj_toc'..i,.26+i*.14) end; runTimer('tj_meio',1.0) end
local function comeca(m,story) alvoM=m; alvoS=story; playSound('confirmMenu',.9); transicao(story and 'sangue' or 'songs',function() alvoSai=true; runTimer('vai',.10) end) end
local LG={'English','Português','Español','Français','Deutsch','Italiano','Русский'}
function salvaLg(v) runHaxeCode('if(FlxG.save.data.modSettings==null) FlxG.save.data.modSettings=new haxe.ds.StringMap(); var m=FlxG.save.data.modSettings.get(md); if(m==null){m=new haxe.ds.StringMap(); FlxG.save.data.modSettings.set(md,m);} m.set("language",v); FlxG.save.flush();',{md=modFolder,v=v}) end
function monta()
  local q=ID[cur]; limpa(); 
  if q=='ach' then for i,b in ipairs(BAD) do local ok=isAchievementUnlocked(b[1]); local x=322+(i-1)*130; makeLuaSprite('g'..i,'achievements/'..b[1],x,300); scaleObject('g'..i,.76,.76); setObjectCamera('g'..i,'other'); addLuaSprite('g'..i,true); if not ok then setProperty('g'..i..'.color',getColorFromHex('1C1C24')) end; tex('j'..i,ok and b[2] or '???',x-6,424,15,126,'center',ok and 'FFE27A' or '70768A') end
  else item(1,t('opt')[1],290,function() saindo=true; runHaxeCode([[ import options.OptionsState; import backend.MusicBeatState; OptionsState.onPlayState=true; MusicBeatState.switchState(new OptionsState()); ]]) end,34)
    local lg=getModSetting('language') or 'English'; local kk=false; for _,v in ipairs(LG) do if v==lg then kk=true end end; if not kk then lg='English' end; item(2,t('opt')[2]..':  <  '..lg..'  >',364,function() local k=1; for i,v in ipairs(LG) do if v==lg then k=i end end; salvaLg(LG[k%#LG+1]); idioma(); playSound('scrollMenu',.6); monta() end,28)
    setTextFont('i2','roblox.ttf'); local lq=getPropertyFromClass('backend.ClientPrefs','data.lowQuality'); item(3,t('opt')[3]..':  '..(lq and t('on') or t('off')),432,function() setPropertyFromClass('backend.ClientPrefs','data.lowQuality',not lq); runHaxeCode('ClientPrefs.saveSettings();'); playSound('scrollMenu',.6); monta() end,28) end
  if si>#linhas then si=1 end; pinta()
end
-- ================= tela das semanas (corte diagonal)
local sem=false
local ss=1
local WM={{'Normal Match','Reconnected',"Don't Leave",'Full Servers'},{'Voice Call','Hold On','DELETE'}}
local function semTxt()
  for _,k in ipairs({'sg1','sg2','sg3','sg4'}) do removeLuaText(k,true) end
  local x=ss==1 and (TOQ and 290 or 56) or (TOQ and 410 or 640); local al=ss==1 and 'left' or 'right'; local dx=ss==1 and -90 or 90; local cor=ss==1 and '6CF06C' or 'FF4A36'
  tex('sg1',t('wk')[ss],x+dx,452,30,584,al,cor); setTextFont('sg1',L=='ru' and 'roblox.ttf' or 'bungee.ttf'); tex('sg2',t('wn')[ss],x+dx,484,58,584,al); setTextFont('sg2',L=='ru' and 'roblox.ttf' or 'bungee.ttf'); setTextBorder('sg2',4,'000000')
  tex('sg3',table.concat(WM[ss],'  -  '),x+dx,560,19,584,al,'E4E8F0'); tex('sg4','<  '..DIFS[dif]:upper()..'  >',x+dx,592,32,584,al,'FFFFFF'); setTextFont('sg4',L=='ru' and 'roblox.ttf' or 'bungee.ttf')
  for i=1,4 do startTween(nil,'sg'..i,{x=x},.32,{ease='backOut',startDelay=i*.04}) end
end
-- a semana 1 e uma foto normal; indo pra semana 2 o bicho fura a foto no meio e rasga ela com as garras. voltando, a foto se fecha
local rg=0          -- 0 = foto inteira, 1 = rasgada
local fase=nil      -- 'fura' > 'puxa' > 'abre' | 'fecha'
local ft=0
local ent=0
local v1,v2=0,0
local G0,G1={0,0,0,0},{0,0,0,0}
local function papeis(n) for i=1,n do local g='pp'..i; if luaSpriteExists(g) then cancelTween(g..'x'); cancelTween(g..'y'); cancelTween(g..'a'); removeLuaSprite(g,true) end; makeLuaSprite(g,'subst/papelzinho',616+math.random(-30,30),60+(i-1)*600/n); local z=math.random(25,95)/100; scaleObject(g,z,z,false); setObjectCamera(g,'other'); addLuaSprite(g,true); local d=math.random(-420,420); local q=math.random(70,130)/100
  doTweenX(g..'x',g,616+d,q,'quadOut'); doTweenY(g..'y',g,760,q,'quadIn'); doTweenAngle(g..'a',g,math.random(-500,500),q) end end
local function semMuda(n,ja)
  if n==ss and not ja then return end
  ss=n; playSound('scrollMenu',.7)
  if not ja then ft=0; if n==2 then fase='fura'; playSound('subst_golpe',.55); cameraShake('other',.012,.25); papeis(8) else fase='fecha' end end
  for _,k in ipairs({'folhaL','folhaR'}) do doTweenColor(k..'c',k,n==1 and 'FFFFFF' or '6C6470',.45,'linear') end; semTxt()
end
local function semAnda(e)
  ft=ft+e; ent=ent+(1-ent)*math.min(1,e*7); setProperty('camGame.visible',ent<.99); local t_=0 -- tremor
  if fase=='fura' then t_=5; if ft>.26 then fase='puxa'; ft=0 end
  elseif fase=='puxa' then rg=.07+.05*math.sin(ft*40)*math.max(0,1-ft*3)+ft*.12; t_=3; if ft>.34 then fase='abre'; ft=0; playSound('subst_golpe',.9); cameraShake('other',.022,.35); cameraFlash('other','50FF1800',.35); papeis(18) end
  elseif fase=='abre' then local u=math.min(1,ft/.55); local v=u-1; rg=.13+.87*(1+2.2*v*v*v+1.2*v*v); if u>=1 then fase=nil; rg=1 end
  elseif fase=='fecha' then rg=rg+(0-rg)*math.min(1,e*9); if rg<.004 then rg=0; fase=nil; playSound('subst_bloco',.5); cameraShake('other',.006,.15) end end
  local a=430*rg; local res=(rg>.9 and math.sin(tm*1.6)*5 or 0)+(rg>.9 and math.max(0,math.sin(tm*.9)-.93)*160 or 0); local q=t_>0 and math.random(-10,10)/10*t_ or 0; local sobe=(1-ent)*760
  setProperty('folhaL.x',-38-a-res); setProperty('folhaL.y',-22+q+sobe); setProperty('folhaL.angle',-3.2*rg); setProperty('folhaR.x',570+a+res); setProperty('folhaR.y',-22-q+sobe); setProperty('folhaR.angle',3.2*rg)
  int=(rg==0 and not fase) and math.min(1,int+e*2.5) or 0; setProperty('folha.x',-38); setProperty('folha.y',-22+sobe); setProperty('folha.alpha',int); setProperty('folha.visible',int>0)
  local gz=fase=='fura' and math.min(1,ft/.14) or ((ss==2 or rg>.03) and 1 or 0); if fase=='fecha' then gz=math.min(1,rg*4) end
  for i,g in ipairs({'rg0','rg1'}) do local b=i==1 and G0 or G1; setProperty(g..'.visible',gz>.02); scaleObject(g,.3+.7*gz,.3+.7*gz,false); setProperty(g..'.alpha',math.min(1,gz*1.6)); local s_=i==1 and 1 or -1; setProperty(g..'.x',b[1]+s_*(430-a)-s_*res+q); setProperty(g..'.y',b[2]+q+math.sin(tm*1.3+i)*3); setProperty(g..'.angle',s_*(-3*rg+math.sin(tm*1.1+i)*.8)) end
  local ap=rg>.002; setProperty('rgf.visible',ap); setProperty('rgb.visible',ap); local z=.86+.14*rg+math.sin(tm*1.1)*.006; scaleObject('rgb',z,z,false); setProperty('rgb.y',math.sin(tm*1.3)*4); setProperty('rgb.x',ss==2 and math.random()<e*2 and math.random(-8,8) or 0)
  local k=math.min(1,e*4); v1=v1+((ss==1 and .85 or 0)-v1)*k; v2=v2+((ss==2 and 1 or 0)-v2)*k; setSoundVolume('mu1',v1); setSoundVolume('mu2',v2)
end
local SPS={'semf','rgf','rgb','folhaL','folhaR','folha','rg0','rg1'}
local function semAbre()
  sem=true; ss=1; rg=0; fase=nil; ent=0; v1,v2=0,0
  makeLuaSprite('semf',nil,-60,-60); makeGraphic('semf',1400,840,'08080C'); G0={0,235}; G1={886,198}
  for _,q in ipairs({{'rgf','rasga_fundo',-38,-22},{'rgb','rasga_bicho',0,0},{'folhaL','folhaL',-38,800},{'folhaR','folhaR',570,800},{'folha','folha',-38,800},{'rg0','rasga_g0',G0[1],G0[2]},{'rg1','rasga_g1',G1[1],G1[2]}}) do makeLuaSprite(q[1],'subst/'..q[2],q[3],q[4]) end
  for _,k in ipairs(SPS) do setObjectCamera(k,'other'); addLuaSprite(k,true) end; scaleObject('rgf',1.06,1.06); int=1; for _,k in ipairs({'rgf','rgb','rg0','rg1'}) do setProperty(k..'.visible',false) end
  playSound('subst_mundo1',0,'mu1',true); playSound('subst_mundo2',0,'mu2',true); local mt=(getSoundTime('') or 0)%19200; setSoundTime('mu1',mt); setSoundTime('mu2',mt); runHaxeCode("FlxG.sound.music.fadeOut(.5,0);")
  setTextString('aj',''); tex('semh',t('semd'),0,688,16,1280,'center','E4E8F0'); semMuda(1,true); setObjectOrder('tj',9999)
end
local function semLimpa() sem=false; setProperty('camGame.visible',true); for _,w in ipairs({'folhaLc','folhaRc'}) do cancelTween(w) end; stopSound('mu1'); stopSound('mu2'); runHaxeCode("FlxG.sound.music.fadeIn(.8,0,1);"); for _,k in ipairs(SPS) do if luaSpriteExists(k) then removeLuaSprite(k,true) end end; for i=1,18 do if luaSpriteExists('pp'..i) then for _,q in ipairs({'x','y','a'}) do cancelTween('pp'..i..q) end; removeLuaSprite('pp'..i,true) end end; for _,k in ipairs({'sg1','sg2','sg3','sg4','semh'}) do removeLuaText(k,true) end end
local function semVai()
  playSound('confirmMenu',1); cameraFlash('other','FFFFFF',.35); for _,k in ipairs(ss==1 and {'folha','folhaL','folhaR'} or {'rgb'}) do startTween(nil,k..'.scale',{x=1.22,y=1.22},.9,{ease='sineOut'}) end; alvoM=nil; alvoS=true; saindo=true; runTimer('semvai',.55)
end
-- ================= loja por dentro (o balcao da esquerda e o lugar de quem vende)
-- pagina 1: cada item libera uma musica (o chapeu so vende quando tudo ja foi levado). pagina 2: setas
local LJT={{{id='controle',p=100,img='controle',n='c2',musica=true},{id='fita',p=120,img='fita',n='i_fita',musica=true,s2=true},{id='botao',p=140,img='botao',n='i_botao',musica=true,s2=true},{id='mascara',p=160,img='mascara',n='mask',musica=true,s2=true},{id='flor',p=180,img='flor',n='i_flor',musica=true,s2=true},{id='chapeu',p=200,img='chapeu',n='i_chapeu',musica=true,ultimo=true}},
 {{id='ouro',p=150,img='ouro',n='gold'},{id='vidro',p=250,img='vidro',n='glass'},{},{id='baralho',img='baralho',n='deck',breve=true},{id='xadrez',img='xadrez',n='xad',breve=true},{}}}
local LJ=LJT[1]
local ljPg=1
local fez
local function bg(tag) setTextFont(tag,L=='ru' and 'roblox.ttf' or 'bungee.ttf') end
local lj=1
local ljOn=false
local LP={{698,301,338},{910,301,338},{1122,301,338},{698,481,528},{910,481,528},{1122,481,528}} -- x, tabua, plaquinha
local ljS={}
local function robux() return tonumber(getDataFromSave('substitute','rbx',0)) or 0 end
local rbV=0
local function carteira(v) setTextString('rb_t',tostring(math.floor(v+.5))); local w=getProperty('rb_t.width') or 12; local x=640-(35+w)/2; setProperty('rb_m.x',x); setProperty('rb_t.x',x+35) end
local function salvaD(k,v) setDataFromSave('substitute',k,v); flushSaveData('substitute') end
local function tem(id) return getDataFromSave('substitute','tem_'..id,false)==true end
local function usa(id) return getDataFromSave('substitute','usa_'..id,false)==true end
local function noFundo(tag) setObjectCamera(tag,'other'); addLuaSprite(tag,true); setObjectOrder(tag,getObjectOrder('topo')) end
-- a vendedora: entra pela cortina, olha a prateleira e fala uma linha por item
local fala,falaN,falaT='',0,0
local function vendAnim(a) if luaSpriteExists('lvd') then playAnim('lvd',a,true); vendA=a end end
local function vendFala(k) fala=t(k); falaN=0; falaT=0; setTextString('lft',''); setProperty('lba.visible',true) end
local function podeLevar(it) -- 1 liberado; 2 falta a semana 2; 3 falta terminar todas as outras musicas
  if it.s2 and not fez('Delete') then return 2 end
  if it.ultimo then for _,m in ipairs({'Delete','Player 2','Replay','Restart','Am I Him','Good Game'}) do if not fez(m) then return 3 end end end
  return 1
end
local function ljOlha() local it=LJ[lj]; if not it.id then vendFala('v_x'); return end; if it.musica and not tem(it.id) then local q=podeLevar(it); if q==2 then vendFala('v_req'); return elseif it.ultimo then vendFala(q==3 and 'v_last' or 'v_please'); return end end; vendFala('v_'..it.id) end
local function ljPinta()
  for i,it in ipairs(LJ) do local k=i==lj; local P=LP[i]
    setTextColor('ln'..i,k and '7A2CD0' or '2A2A34')
    if it.id and not it.breve then local s=tem(it.id) and (usa(it.id) and not it.musica and t('eq') or t('own')) or tostring(it.p); local ok=tem(it.id) or podeLevar(it)==1; setProperty('li'..i..'.color',getColorFromHex(ok and 'FFFFFF' or '6E6A86')); setTextString('lp'..i,s); setTextColor('lp'..i,tem(it.id) and (usa(it.id) and '1E9A3C' or '5A5A66') or (ok and robux()>=it.p and 'B07800' or 'C8301E'))
      setProperty('lm'..i..'.visible',not tem(it.id)); setProperty('lp'..i..'.x',P[1]-74+(tem(it.id) and 0 or 11)); setProperty('lm'..i..'.x',P[1]-34) end end
  setProperty('lbr.x',LP[lj][1]-160); setProperty('lbr.y',LP[lj][2]-215)
end
local function ljTiraItens() for i=1,6 do for _,k in ipairs({'li','lm'}) do if luaSpriteExists(k..i) then removeLuaSprite(k..i,true) end end; removeLuaText('ln'..i,true); removeLuaText('lp'..i,true) end end
local function ljItens()
  for i,it in ipairs(LJ) do local P=LP[i]; makeLuaSprite('li'..i,'subst/lj_'..(it.img or 'caixa'),0,0); noFundo('li'..i); ljS[i]={k=i>3 and .56 or .74,y=0,p=0}; if not it.id or it.breve then setProperty('li'..i..'.color',getColorFromHex('8A86A0')) end
    tex('ln'..i,it.id and t(it.n) or '???',P[1]-74,P[3]-(it.id and 21 or 19),13,148,'center'); tex('lp'..i,t('soon'),P[1]-74,P[3]-1,15,148,'center','8A8A98'); for _,k in ipairs({'ln','lp'}) do setTextBorder(k..i,0,'FFFFFF') end; setTextFont('lp'..i,L=='ru' and 'roblox.ttf' or 'bungee.ttf')
    if it.id and not it.breve then makeLuaSprite('lm'..i,'subst/moeda',P[1]-34,P[3]-2); setGraphicSize('lm'..i,20,20,true); noFundo('lm'..i) end end
end
local function ljTitulo() setTextString('lpg','<   '..t('pg'..ljPg)..'   >') end
local function ljPagina(d) ljPg=(ljPg-1+d)%#LJT+1; LJ=LJT[ljPg]; lj=1; ljTiraItens(); ljItens(); ljTitulo(); ljPinta(); for i=1,6 do ljS[i].k=.4 end; playSound('scrollMenu',.7); vend1=true; ljOlha() end
local function ljAbre()
  ljPg=1; LJ=LJT[1]
  ljOn=true; lj=1; setProperty('camGame.visible',false); makeLuaSprite('lfu','subst/lj_fundo',0,0); noFundo('lfu')
  makeAnimatedLuaSprite('lvd','subst/lj_vend',14,120); addAnimationByPrefix('lvd','entra','entra',22,false); addAnimationByPrefix('lvd','idle','idle',12,true); addAnimationByPrefix('lvd','compra','compra',18,false); addAnimationByPrefix('lvd','nega','nega',18,false); noFundo('lvd'); vendAnim('entra'); vend1=false
  makeLuaSprite('lbr','subst/lj_brilho',0,0); scaleObject('lbr',2,2); setBlendMode('lbr','add'); setProperty('lbr.color',getColorFromHex('FFC870')); noFundo('lbr')
  ljItens(); tex('lpg','',700,96,20,420,'center','F4E6C8'); bg('lpg'); tex('lph',t('pgh'),700,122,13,420,'center','C9B48E')
  makeLuaSprite('lba','subst/lj_balao',318,182); noFundo('lba'); setProperty('lba.visible',false); tex('lft','',336,196,16,212,'left','1C1C22'); setTextBorder('lft',0,'FFFFFF')
  setTextString('aj',t('shd')); ljTitulo(); ljPinta()
end
local function ljAnda(e)
  if vendA~='idle' and getProperty('lvd.animation.curAnim.finished') then vendAnim('idle'); if not vend1 then vend1=true; vendFala(fimS2 and 'v_oi2' or 'v_oi') end; ljQ=0 end
  ljQ=(fala=='' and vend1 and (ljQ or 0)+e) or 0; if fimS2 and ljQ>3.5 then ljQ=0; ljSg=(ljSg or 0)%4+1; vendFala('v_sg'..ljSg) end
  if fala~='' then falaT=falaT+e; local n=math.floor(falaT*34); if n~=falaN then falaN=n; local c=0; local out={}; for ch in fala:gmatch('[%z\1-\127\194-\244][\128-\191]*') do c=c+1; if c<=n then out[#out+1]=ch end end; setTextString('lft',table.concat(out)); if n<=c and n%3==0 then playSound('subst_fala',.35) end end; if falaT>7 then fala=''; setTextString('lft',''); setProperty('lba.visible',false) end end
  for i,it in ipairs(LJ) do local S,P=ljS[i],LP[i]; local k=i==lj; local al=(i>3 and .56 or .74)*(k and 1.14 or 1); S.k=S.k+(al-S.k)*math.min(1,e*12); S.p=math.max(0,S.p-e*1.6)
    local y=k and 5+math.sin(tm*3.4)*4 or 0; S.y=S.y+(y-S.y)*math.min(1,e*10); local pu=math.sin(S.p*math.pi)*46; local g='li'..i; scaleObject(g,S.k*(k and 1+math.sin(tm*3.4)*.008 or 1),S.k,true)
    setProperty(g..'.x',P[1]-95*S.k+(S.no or 0)*math.sin(tm*60)*5); setProperty(g..'.y',P[2]-181*S.k-math.max(0,S.y)-pu); setProperty(g..'.angle',k and math.sin(tm*1.7)*2.2+S.p*0 or 0); if S.no then S.no=S.no-e*3; if S.no<=0 then S.no=nil end end end
  setProperty('lbr.alpha',.34+math.sin(tm*3.4)*.07)
end
local function ljLimpa() ljOn=false; setProperty('camGame.visible',true); cancelTimer('ajv'); setTextColor('aj','E4E8F0'); for _,k in ipairs({'lfu','lbr','lvd','lba'}) do removeLuaSprite(k,true) end; removeLuaText('lft',true); fala=''; ljTiraItens(); removeLuaText('lpg',true); removeLuaText('lph',true); for i=1,8 do if luaSpriteExists('lc'..i) then cancelTween('lcx'..i); cancelTween('lcy'..i); removeLuaSprite('lc'..i,true) end end end
local function ljVeste(id,v) for _,q in ipairs(LJT[2]) do if q.id and not q.breve and not q.musica then salvaD('usa_'..q.id,q.id==id and v) end end end -- so um tipo de seta por vez
local function ljCompra()
  local it=LJ[lj]; vend1=true; if not it.id or it.breve then playSound('cancelMenu',.7); ljS[lj].no=1; vendAnim('nega'); vendFala(it.id and 'v_'..it.id or 'v_x'); return end
  if tem(it.id) and it.musica then ljS[lj].p=.6; playSound('scrollMenu',.8); vendFala('v_'..it.id)
  elseif tem(it.id) then ljVeste(it.id,not usa(it.id)); ljS[lj].p=.6; playSound('scrollMenu',.8)
  elseif podeLevar(it)~=1 then playSound('cancelMenu',.7); ljS[lj].no=1; vendAnim('nega'); vendFala(podeLevar(it)==2 and 'v_req' or 'v_last')
  elseif robux()>=it.p then salvaD('rbx',robux()-it.p); salvaD('tem_'..it.id,true); if not it.musica then ljVeste(it.id,true) end; vendAnim('compra'); vendFala(it.musica and 'v_'..it.id or 'v_skin'); playSound('confirmMenu',1); ljS[lj].p=1
    for i=1,8 do local g='lc'..i; if luaSpriteExists(g) then removeLuaSprite(g,true) end; makeLuaSprite(g,'subst/moeda',LP[lj][1]-14,LP[lj][2]-70); setGraphicSize(g,28,28,true); setObjectCamera(g,'other'); addLuaSprite(g,true); local d=.5+i*.06; doTweenX('lcx'..i,g,205+(i%4)*24,d,'sineInOut'); doTweenY('lcy'..i,g,470-(i%3)*8,d,'backIn') end
  else playSound('cancelMenu',.8); ljS[lj].no=1; vendAnim('nega'); vendFala('v_poor'); setTextString('aj',t('poor')); setTextColor('aj','FF6A5A'); runTimer('ajv',1.4) end
  ljPinta()
end
-- ================= freeplay: pagina de jogos, abas Lore e Fun
local fpOn=false
local fpI=1
local fpS={}
local fpO,fpA=0,0 -- a pagina rola pra baixo quando a quarta prateleira aparece
local function fpFila(i) for q,P in ipairs(PRA) do if i<=P[2] then return q,i-P[1] end end end
local function fpPos(i) local q,c=fpFila(i); return 46+c*172, 52+(q-1)*212+38-fpO end
function fez(n) return (tonumber(runHaxeCode("import backend.Highscore; var q=0; for(d in 0...2) q+=Highscore.getScore(m,d); return q;",{m=n})) or 0)>0 end
local function preso(m) return m.breve or (m.item and not tem(m.item)) end -- quem libera e a compra na loja
local function fpNum(n) local s=tostring(math.floor(n)); while true do local k; s,k=s:gsub('^(-?%d+)(%d%d%d)','%1.%2'); if k==0 then return s end end end
local function fpNota(m) local a=runHaxeCode("import backend.Highscore; return Highscore.getScore(m,d)+'|'+Highscore.getRating(m,d);",{m=m,d=dif-1}) or '0|0'; local p,r=tostring(a):match('([^|]+)|(.+)'); return tonumber(p) or 0,tonumber(r) or 0 end
local function fpPainel()
  local m=MUS[fpI]; for _,k in ipairs({'fd1','fd2','fd3','fd4','fd5','fd6','fd7','fd8'}) do removeLuaText(k,true) end
  for _,k in ipairs({'fdp','fdi','fdb','fdj','fdg','fdd'}) do setProperty(k..'.visible',m~=nil) end; setProperty('fbo.visible',m~=nil)
  if not m then return end
  loadGraphic('fdi','subst/fp_'..m[3]); setGraphicSize('fdi',296,296,true); setProperty('fdi.x',942); setProperty('fdi.y',82)
  local pr=preso(m); setProperty('fdi.color',getColorFromHex(pr and '000000' or 'FFFFFF')); setProperty('fdk.visible',pr); setProperty('fdb.color',getColorFromHex(pr and '55555F' or 'FFFFFF')); local p,r=fpNota(m[1]); if pr then p,r=0,0 end; tex('fd1',pr and '???' or m[2],942,388,27,296,'left'); setTextFont('fd1','bungee.ttf'); tex('fd2',r>0 and string.format('%.0f%%',r*100) or '--',966,428,17,80,'left','C8CCD8'); tex('fd3',m[4],1066,428,17,120,'left','C8CCD8')
  tex('fd4',t('best'),942,464,14,148,'left','8A90A4'); tex('fd8',pr and '' or ANO[fpI],1118,428,17,120,'right','FFE27A'); tex('fd5',p>0 and fpNum(p) or '--',942,482,22,296,'left','FFE27A'); if pr then tex('fd7',m.breve and t('soon') or string.format(t('unl'),t(m.n)),952,272,20,276,'center',m.breve and 'FFFFFF' or 'FFE27A'); setTextBorder('fd7',2.5,'000000') end; tex('fd6',DIFS[dif]:upper(),942,532,19,296,'center',({'FFE27A','FF7A6A'})[dif]); bg('fd6')
end
local function fpLimpaG() for i=1,15 do if luaSpriteExists('fi'..i) then for _,k in ipairs({'fi','fj','fg'}) do removeLuaSprite(k..i,true) end; for _,k in ipairs({'fn','fr','fc'}) do removeLuaText(k..i,true) end; if luaSpriteExists('fk'..i) then removeLuaSprite('fk'..i,true) end end end; removeLuaText('fz1',true); removeLuaText('fz2',true); if luaSpriteExists('fzi') then removeLuaSprite('fzi',true) end end
local function fpNotas() for i,m in ipairs(MUS) do local _,r=fpNota(m[1]); if preso(m) then r=0 end; setTextString('fr'..i,r>0 and string.format('%.0f%%',r*100) or '--') end end
local function fpGrade()
  fpLimpaG(); fpS={}
  for q,P in ipairs(PRA) do local a,n=0,P[2]-P[1]+1; for i=P[1],P[2] do if fez(MUS[i][1]) then a=a+1 end end; setTextString('fq'..q,a..' / '..n); setTextColor('fq'..q,a==n and '7CF07C' or '8A90A4') end
  for i,m in ipairs(MUS) do local x,y=fpPos(i); makeLuaSprite('fi'..i,'subst/fp_'..m[3],x,y); setGraphicSize('fi'..i,126,126,true); noFundo('fi'..i); if preso(m) then setProperty('fi'..i..'.color',getColorFromHex('000000')); makeLuaSprite('fk'..i,'subst/fpu_cadeado',x+33,y+15); setGraphicSize('fk'..i,60,81,true); noFundo('fk'..i) end; fpS[i]={k=.5,a=-.05*i}
    makeLuaSprite('fj'..i,'subst/fpu_joia',x+10,y+102); noFundo('fj'..i); makeLuaSprite('fg'..i,'subst/fpu_gente',x+72,y+102); noFundo('fg'..i); for _,k in ipairs({'fj','fg'}) do setProperty(k..i..'.color',getColorFromHex('9AA0B2')) end
    tex('fn'..i,preso(m) and '???' or m[2],x,y+138,17,160,'left'); tex('fr'..i,'--',x+30,y+102,13,44,'left','FFFFFF'); tex('fc'..i,m[4],x+91,y+102,13,40,'left','FFFFFF') end
  fpNotas(); fpPainel()
end
local function fpAbre()
  fpOn=true; setProperty('camGame.visible',false)
  makeLuaSprite('ffu','subst/fpu_fundo',0,0); noFundo('ffu');
  for q=1,#PRA do local y=52+(q-1)*212-fpO; makeLuaSprite('fp'..q,'subst/fpu_prat',28,y); noFundo('fp'..q); tex('ft'..q,q==4 and t('fan') or q==3 and t('dep') or t('wk')[q]..'   '..t('wn')[q],46,y+6,18,640,'left',({'7CF07C','FF7A6A','FFE27A','FF9AD0'})[q]); bg('ft'..q); tex('fq'..q,'',740,y+8,15,146,'right','8A90A4') end
  makeLuaSprite('fbo','subst/fpu_borda',0,0); noFundo('fbo')
  makeLuaSprite('fdp','subst/fpu_painel',924,64); noFundo('fdp'); makeLuaSprite('fdi','subst/fp_match',942,82); noFundo('fdi'); makeLuaSprite('fdk','subst/fpu_cadeadoG',1035,108); setGraphicSize('fdk',110,147,true); noFundo('fdk'); makeLuaSprite('fdj','subst/fpu_joia',942,429); noFundo('fdj'); makeLuaSprite('fdg','subst/fpu_gente',1042,429); noFundo('fdg'); makeLuaSprite('fdd','subst/fpu_dif',942,524); noFundo('fdd'); makeLuaSprite('fdb','subst/fpu_jogar',942,586); noFundo('fdb')
  setTextString('aj',t('fph')); fpGrade()
end
local function fpLimpa() fpOn=false; setProperty('camGame.visible',true); fpLimpaG(); for _,k in ipairs({'ffu','fp1','fp2','fp3','fp4','fbo','fdp','fdi','fdk','fdj','fdg','fdd','fdb'}) do removeLuaSprite(k,true) end; for _,k in ipairs({'ft1','ft2','ft3','ft4','fq1','fq2','fq3','fq4','fd1','fd2','fd3','fd4','fd5','fd6','fd7','fd8'}) do removeLuaText(k,true) end end
local function fpAnda(e)
  if fpM and math.abs(fpM-mya)>.5 then if mya>690 then fpA=(#PRA-3)*212 elseif mya<58 then fpA=0 end end; fpM=mya
  fpO=fpO+(fpA-fpO)*math.min(1,e*11); if math.abs(fpA-fpO)<.4 then fpO=fpA end
  local function some_(y) return math.max(0,math.min(1,(y-34)/18)) end
  for q=1,#PRA do local y=52+(q-1)*212-fpO; setProperty('fp'..q..'.y',y); setProperty('ft'..q..'.y',y+6); setProperty('fq'..q..'.y',y+8); local a=some_(y+6)*math.max(0,math.min(1,(680-y)/18)); setProperty('fp'..q..'.alpha',math.max(0,math.min(1,(684-y)/18))); setProperty('ft'..q..'.alpha',a); setProperty('fq'..q..'.alpha',a) end
  for i=1,#fpS do local x,y=fpPos(i); setProperty('fj'..i..'.y',y+102); setProperty('fg'..i..'.y',y+102); setProperty('fn'..i..'.y',y+138); setProperty('fr'..i..'.y',y+102); setProperty('fc'..i..'.y',y+102); if luaSpriteExists('fk'..i) then setProperty('fk'..i..'.y',y+15) end; setProperty('fn'..i..'.alpha',some_(y+138)*math.max(0,math.min(1,(704-y-138)/14))); local a=some_(y+102)*math.max(0,math.min(1,(704-y-102)/14)); setProperty('fr'..i..'.alpha',a); setProperty('fc'..i..'.alpha',a) end
  for i,S in ipairs(fpS) do S.a=math.min(1,S.a+e*4); local x,y=fpPos(i); local k=i==fpI; S.k=S.k+((k and 1.06 or 1)-S.k)*math.min(1,e*14); local z=S.k; local g='fi'..i; setProperty(g..'.alpha',math.max(0,S.a)); scaleObject(g,.42*z,.42*z,true); setProperty(g..'.x',x+63-63*z); setProperty(g..'.y',y+63-63*z)
    if k then scaleObject('fbo',.83*z,.83*z,true); setProperty('fbo.x',x+63-69*z); setProperty('fbo.y',y+63-69*z) end end
  local b=1+math.max(0,math.sin(tm*4))*.018; scaleObject('fdb',b,b,true); setProperty('fdb.x',1090-148*b); setProperty('fdb.y',617-31*b)
end
local function fpVai(n) if n~=fpI and MUS[n] then fpI=n; local q=fpFila(n); fpA=math.max(0,math.min((#PRA-3)*212,fpA)); if (q-1)*212<fpA then fpA=(q-1)*212 elseif q*212>fpA+636 then fpA=q*212-636 end; playSound('scrollMenu',.6); fpPainel() end end
local function fpSobe(d) local q,c=fpFila(fpI); q=(q-1+d)%#PRA+1; fpVai(math.min(PRA[q][2],PRA[q][1]+c)) end
local function fpDif(d) dif=(dif-1+d)%2+1; playSound('scrollMenu',.6); fpNotas(); fpPainel() end
local function fpJoga() local m=MUS[fpI]; if m and not preso(m) then comeca(m[1],false) else playSound('cancelMenu',.7); if m then cameraShake('other',.004,.15) end end end
-- ================= abrir / fechar placa
local function some(v) figA=v end
local function entra()
  local q=ID[cur]; playSound('confirmMenu',.6); aberta=true; si=1; jog('pula',true)
  if q=='play' then zoA=2.3; baixoA=55; some(0); transicao('play',function() semAbre() end); return end
  if q=='songs' or q=='shop' then zoA=q=='shop' and 2.1 or 2.3; baixoA=q=='shop' and 90 or 55; some(0); transicao(q,q=='shop' and ljAbre or fpAbre); return end
  zoA=1.62; baixoA=14; troca(q,true); runTimer('monta',.42); setTextString('aj',t('vol')); some(0)
end
local function volta()
  if sem then playSound('cancelMenu',.6); transicao('play',function() semLimpa(); aberta=false; zoA=1; zo=1; baixoA=0; setTextString('aj',t('sel')); some(1) end); return end
  if ljOn or fpOn then playSound('cancelMenu',.6); transicao(ID[cur],function() if ljOn then ljLimpa() else fpLimpa() end; aberta=false; zoA=1; zo=1; baixoA=0; setTextString('aj',t('sel')); some(1) end); return end
  aberta=false; limpa(); cancelTimer('monta'); playSound('cancelMenu',.6); troca(ID[cur],false); zoA=1; baixoA=0; setTextString('aj',t('sel')); some(1)
end
function idioma()
  local op=getModSetting('language'); L=({['Português']='pt',['Español']='es',['Français']='fr',['Deutsch']='de',['Italiano']='it',['Русский']='ru'})[op] or 'en'
end
function onCreate()
  if songName=='Tutorial' and isStoryMode then pula=true; setPropertyFromClass('states.PlayState','isStoryMode',false); makeLuaSprite('pt',nil,-50,-50); makeGraphic('pt',1400,900,'000000'); setObjectCamera('pt','other'); addLuaSprite('pt',true); return end
  on=songName=='Server Lobby'; if not on then return end
  runHaxeCode("import backend.Difficulty; Difficulty.list=['Normal','Hard']; return null;")
  if buildTarget=='mac' or os.getenv('SUBST_FONTES') then runHaxeCode([[ // no Mac o programa nao sabe o nome das fontes: abre os arquivos e registra
    import openfl.text.Font; import openfl.utils.Assets; import sys.FileSystem; import backend.Paths; import flixel.FlxG;
    if(FlxG.save.data!=null && Font.__registeredFonts[0].__fontPath!='sub') { var ult=null;
      for(n in ['bungee.ttf','chat.ttf','filme.ttf','vcr.ttf','roblox.ttf']) try{ var c=Paths.font(n); if(FileSystem.exists(c)){ var f=Font.fromFile(FileSystem.absolutePath(c)); if(f!=null){ f.name='sub_'+n; f.__fontPath=c; Font.__registeredFonts.insert(0,f); Font.__fontByName.set(f.fontName,f); Assets.cache.setFont(c,f); ult=f; } } }catch(e:Dynamic){ trace('fonte '+n+' '+e); }
      if(ult!=null) ult.__fontPath='sub'; }
    return null;
  ]]) end
  runHaxeCode("import openfl.display.BitmapData; import flixel.FlxG; import backend.Paths; var b=BitmapData.fromFile(Paths.modFolders('images/subst/mouse.png')); if(b!=null) FlxG.mouse.load(b,1,0,0); return null;")
  initSaveData('substitute'); idioma()
  for i,q in ipairs(ID) do makeLuaSprite('pan_'..q,'subst/pan_'..q..'0',0,-180); setScrollFactor('pan_'..q,0,0); addLuaSprite('pan_'..q,false)
    if q~='shop' and q~='play' and q~='songs' then makeLuaSprite('paa_'..q,'subst/pan_'..q..'1',0,-180); setScrollFactor('paa_'..q,0,0); setProperty('paa_'..q..'.visible',false); addLuaSprite('paa_'..q,false) end end
  setProperty('skipCountdown',true); setPropertyFromClass('openfl.Lib','application.window.title','SUBSTITUTE - 4 players online')
end
function onStartCountdown() if pula then loadSong('Server Lobby',1); return Function_Stop end end
-- aviso da IA: uma vez por abertura do jogo, logo depois de apertar pra comecar
local IA={en={'MADE WITH THE HELP OF AI','This game was built with AI assistance.\nIt is not AI slop: the ideas, the characters\nand every choice were directed by GhostyRafa.',TOQ and 'TAP to continue' or 'Press ENTER'},pt={'FEITO COM AJUDA DE IA','Este jogo foi feito com o auxílio de inteligência artificial.\nNão é AI slop: as ideias, os personagens\ne cada escolha foram dirigidos por GhostyRafa.',TOQ and 'Toque para continuar' or 'Aperte ENTER'},es={'HECHO CON AYUDA DE IA','Este juego se hizo con ayuda de inteligencia artificial.\nNo es AI slop: las ideas, los personajes\ny cada decisión fueron dirigidos por GhostyRafa.',TOQ and 'Toca para continuar' or 'Pulsa ENTER'},fr={'FAIT AVEC L\'AIDE DE L\'IA','Ce jeu a été réalisé avec l\'aide de l\'IA.\nCe n\'est pas de l\'AI slop : idées, personnages\net choix ont été dirigés par GhostyRafa.',TOQ and 'Touche pour continuer' or 'Appuie sur ENTRÉE'},de={'MIT HILFE VON KI GEMACHT','Dieses Spiel entstand mit Hilfe von KI.\nEs ist kein AI slop: Ideen, Figuren und\nalle Entscheidungen stammen von GhostyRafa.',TOQ and 'Zum Fortfahren tippen' or 'ENTER drücken'},it={'FATTO CON L\'AIUTO DELL\'IA','Questo gioco è stato creato con l\'aiuto dell\'IA.\nNon è AI slop: idee, personaggi e ogni\nscelta sono stati diretti da GhostyRafa.',TOQ and 'Tocca per continuare' or 'Premi INVIO'},ru={'СДЕЛАНО С ПОМОЩЬЮ ИИ','Эта игра создана с помощью ИИ.\nЭто не AI slop: идеями, персонажами\nи каждым решением руководил GhostyRafa.',TOQ and 'Коснись, чтобы продолжить' or 'Нажми ENTER'}}
local iaT=0
-- escolha da lingua: so na primeira vez que o jogo abre (depois fica nas opcoes)
local lgOn,lgI,lgT=false,1,0
local LGT={'CHOOSE YOUR LANGUAGE','ESCOLHA O SEU IDIOMA','ELIGE TU IDIOMA','CHOISIS TA LANGUE','WÄHLE DEINE SPRACHE','SCEGLI LA TUA LINGUA','ВЫБЕРИ ЯЗЫК'}
local LGD=TOQ and {'A  confirm','A  confirmar','A  confirmar','A  valider','A  bestätigen','A  conferma','A  выбрать'} or {'ARROWS  choose      ENTER  confirm','SETAS  escolher      ENTER  confirmar','FLECHAS  elegir      ENTER  confirmar','FLÈCHES  choisir      ENTRÉE  valider','PFEILE  wählen      ENTER  bestätigen','FRECCE  scegli      INVIO  conferma','СТРЕЛКИ  выбор      ENTER  готово'}
local function lgPinta() setTextString('lgt',LGT[lgI]); setTextString('lgd',LGD[lgI])
  for i=1,#LG do setTextColor('lg'..i,i==lgI and 'F5CD30' or '8A8A94'); local k=i==lgI and 1.16 or 1; doTweenX('lgx'..i,'lg'..i..'.scale',k,.12); doTweenY('lgy'..i,'lg'..i..'.scale',k,.12) end end
local function lgAbre()
  if getDataFromSave('substitute','lingua')==true then return false end
  lgOn=true; lgT=0; setPropertyFromClass('flixel.FlxG','mouse.visible',not TOQ); local op=getModSetting('language'); lgI=1; for i,v in ipairs(LG) do if v==op then lgI=i end end
  if lgI==1 then local c=tostring(runHaxeCode("import openfl.system.Capabilities; return Capabilities.language;")):lower():sub(1,2); for i,v in ipairs({'en','pt','es','fr','de','it','ru'}) do if v==c then lgI=i end end end -- ja vem marcada a lingua do aparelho
  makeLuaSprite('ia',nil,-10,-10); makeGraphic('ia',1300,740,'0A0A0C'); setObjectCamera('ia','other'); addLuaSprite('ia',true)
  tex('lgt','',140,74,40,1000,'center','FFFFFF'); for i,v in ipairs(LG) do tex('lg'..i,v,390,132+i*58,32,500,'center') end; tex('lgd','',140,654,20,1000,'center','9A9AA2'); lgPinta(); return true
end
local function iaAbre()
  if lgAbre() then return end
  if runHaxeCode("import backend.Paths; if(Paths.dumpExclusions.contains('viu_ia')) return true; Paths.dumpExclusions.push('viu_ia'); return false;")==true then return end; setPropertyFromClass('flixel.FlxG','mouse.visible',false); iaT=8; local w=IA[L] or IA.en
  makeLuaSprite('ia',nil,-10,-10); makeGraphic('ia',1300,740,'0A0A0C'); setObjectCamera('ia','other'); addLuaSprite('ia',true)
  tex('ia1',w[1],140,210,44,1000,'center','F5CD30'); tex('ia2',w[2],140,310,27,1000,'center'); tex('ia3',w[3],140,500,20,1000,'center','9A9AA2')
end
local function iaAnda(e)
  iaT=iaT-e; if iaT>7.2 or not (iaT<=0 or keyJustPressed('accept') or mouseClicked('left')) then return end
  iaT=0; for _,k in ipairs({'ia1','ia2','ia3'}) do doTweenAlpha(k..'z',k,0,.35) end; doTweenAlpha('iaz','ia',0,.6); runTimer('iafim',.65)
end
local function lgAnda(e)
  lgT=lgT+e; local mx,my=getMouseX('other'),getMouseY('other'); local mov=not TOQ and math.abs(mx-mxa)+math.abs(my-mya)>2; mxa,mya=mx,my; local clic=not TOQ and mouseClicked('left'); if lgT<.35 then return end
  local v,ok=lgI,keyJustPressed('accept'); if keyJustPressed('ui_up') then lgI=(lgI-2)%#LG+1 end; if keyJustPressed('ui_down') then lgI=lgI%#LG+1 end
  if mov or clic then for i=1,#LG do if mx>390 and mx<890 and my>=124+i*58 and my<182+i*58 then lgI=i; ok=ok or clic end end end
  if v~=lgI then playSound('scrollMenu',.6); lgPinta() end
  if ok then lgOn=false; playSound('confirmMenu',.7); salvaLg(LG[lgI]); setDataFromSave('substitute','lingua',true); flushSaveData('substitute'); idioma()
    for _,k in ipairs({'lgt','lgd'}) do removeLuaText(k,true) end; for i=1,#LG do cancelTween('lgx'..i); cancelTween('lgy'..i); removeLuaText('lg'..i,true) end; removeLuaSprite('ia',true)
    setTextString('aj',t('sel')); setTextString('t2',(t('full'):gsub('^4/4',fimS2 and '2/4' or '5/4'))); iaAbre(); if iaT<=0 then setPropertyFromClass('flixel.FlxG','mouse.visible',not TOQ) end end
end
function onCreatePost()
  if not on then return end
  runHaxeCode([[ function poe(k,x,y,a){ var c=getVar(k); if(c==null) return; c.visible=(x>-300&&x<1580&&a>0.02); c.alpha=a; var s=0.86*c.jsonScale; c.scale.set(s,s); var w=c.frameWidth; var h=c.frameHeight; c.offset.set(0,0); c.x=x-w/2; c.y=y+61-(h+h*s)/2; } ]])
  setProperty('camHUD.visible',false); setProperty('isCameraOnForcedPos',true); setProperty('canPause',false); setProperty('allowDebugKeys',false); setProperty('dad.visible',false); setPropertyFromClass('flixel.FlxG','mouse.visible',not TOQ)
  setProperty('boyfriend.visible',false); setProperty('gf.visible',false); extra('steph','stephani'); extra('kaua','kaua'); extra('raf','rafael'); for _,k in ipairs({'steph','kaua','raf'}) do setScrollFactor(k,0,0); runHaxeCode("getVar('"..k.."').scrollFactor.set(0,0);") end
  makeAnimatedLuaSprite('jog','subst/lob_jog',0,0); for _,a in ipairs({'idle','esq','dir','pula'}) do addAnimationByPrefix('jog',a,a,a=='idle' and 20 or 24,a=='idle') end; playAnim('jog','idle',true); setScrollFactor('jog',0,0); addLuaSprite('jog',true); poeJog()
  makeLuaSprite('vi','subst/vinheta',0,0); scaleObject('vi',2,2); setObjectCamera('vi','other'); setProperty('vi.alpha',.22); addLuaSprite('vi',true)
  makeLuaSprite('topo','subst/topo',0,0); setObjectCamera('topo','other'); addLuaSprite('topo',true)
  tex('t1','SUBSTITUTE',150,10,17,0,'left','FFE27A'); fimS2=(tonumber(runHaxeCode("import backend.Highscore; var q=0; for(d in 0...2) q+=Highscore.getScore('Delete',d); return q;")) or 0)>0; tex('t2',(t('full'):gsub('^4/4',fimS2 and '2/4' or '5/4')),980,11,16,284,'right','B8F0B0'); makeLuaSprite('rb_m','subst/moeda',600,2); scaleObject('rb_m',.30,.30); setObjectCamera('rb_m','other'); addLuaSprite('rb_m',true); rbV=tonumber(getDataFromSave('substitute','rbx_v',0)) or 0; tex('rb_t','0',634,8,20,0,'left','FFD23A'); carteira(rbV)
  tex('aj',t('sel'),0,690,16,1280,'center','E4E8F0')
  runTimer('chega',1.3); iaAbre()
end
local FG={steph={5,-15.5},kaua={2,-15.5},raf={3,-16.5}} -- cada amigo do lado de uma placa
function poeJog() local z=JZ or .72; scaleObject('jog',z,z); end
local function anda(e)
  ang=ang+(angA-ang)*math.min(1,e*5.2); zo=zo+(zoA-zo)*math.min(1,e*(saindo and 2.4 or 4.4)); baixo=baixo+(baixoA-baixo)*math.min(1,e*4.4); fig=fig+(figA-fig)*math.min(1,e*8)
  local g=aberta and 0 or 1; local olho=ang+(math.sin(tm*.5)*.5+(mxa>0 and (mxa-640)/640*2.2 or 0))*g; ol=(ol or olho)+(olho-(ol or olho))*math.min(1,e*9); yo=(yo or 0)+((ID[cur]=='shop' and 78 or 0)-(yo or 0))*math.min(1,e*5); local y=-180-baixo+yo+math.sin(tm*.8)*2.5*g
  for i,q in ipairs(ID) do local x=640+volt((i-1)*72-ol)*PG-720; setProperty('pan_'..q..'.x',math.floor(x+.5)); setProperty('pan_'..q..'.y',y); if q~='shop' and q~='play' and q~='songs' then setProperty('paa_'..q..'.x',math.floor(x+.5)); setProperty('paa_'..q..'.y',y) end end
  for k,f in pairs(FG) do local x=640+volt((f[1]-1)*72+f[2]-ol)*PG; runHaxeFunction('poe',{k,x,634-baixo+yo,fig}) end
  setProperty('camGame.zoom',zo); setProperty('jog.x',640-getProperty('jog.width')/2+math.sin(tm*.5)*2); setProperty('jog.y',(JY or 404)+baixo+(1-fig)*330); if jogT then jogT=jogT-e; if jogT<=0 then jogT=nil; playAnim('jog','idle',true) end end
end
local function dentro(x,y,w,h) return mxa>=x and mxa<=x+w and mya>=y and mya<=y+h end
function onUpdate(e)
  if not on then return end
  tm=tm+e; anda(e); if sem then semAnda(e) elseif ljOn then ljAnda(e) elseif fpOn then fpAnda(e) end
  local rr=robux(); if entrou==1 and rbV~=rr then if rr>rbV and not rbG then rbG=true; tex('rb_g',t('got')..'  +'..(rr-rbV)..'  ROBUX',240,52,30,800,'center','FFD23A'); setTextFont('rb_g',L=='ru' and 'roblox.ttf' or 'bungee.ttf'); setTextBorder('rb_g',3,'000000'); playSound('subst_msg',.8); runTimer('rbf',2.6) end; local d=rr-rbV; rbV=rbV+(d>0 and 1 or -1)*math.min(math.abs(d),math.max(1,math.abs(d)*e*3.2)); carteira(rbV); if rbV==rr then salvaD('rbx_v',rr) end end
  if lgOn then lgAnda(e); return end
  if iaT>0 then iaAnda(e); return end
  if saindo or entrou==0 then return end
  local mx,my=getMouseX('other'),getMouseY('other'); local mov=math.abs(mx-mxa)+math.abs(my-mya)>2; mxa,mya=mx,my; local clic=mouseClicked('left'); if TOQ then mov=false; clic=false; mxa=640 end
  if sem then
    if keyJustPressed('ui_left') then semMuda(1) elseif keyJustPressed('ui_right') then semMuda(2) end
    if keyJustPressed('ui_up') or keyJustPressed('ui_down') then dif=(dif-1+(keyJustPressed('ui_up') and 1 or -1))%2+1; playSound('scrollMenu',.6); setTextString('sg4','<  '..DIFS[dif]:upper()..'  >') end
    if clic then local lado=mx<(ss==1 and 900 or 320) and 1 or 2; if lado~=ss then semMuda(lado) elseif dentro(ss==1 and 56 or 864,586,360,48) then dif=dif%2+1; playSound('scrollMenu',.6); setTextString('sg4','<  '..DIFS[dif]:upper()..'  >') else semVai() end; return end
    if keyJustPressed('accept') then semVai() elseif keyJustPressed('back') or (not TOQ and mouseClicked('right')) then volta() end
    return
  end
  if ljOn then
    if keyboardJustPressed('Q') or keyboardJustPressed('E') or (clic and dentro(700,86,420,56)) then ljPagina((keyboardJustPressed('Q') or clic and mxa<910) and -1 or 1); return end
    local v=lj; if keyJustPressed('ui_left') then if lj==1 then ljPagina(-1); lj=6; v=0 else lj=lj-1 end elseif keyJustPressed('ui_right') then if lj==6 then ljPagina(1); v=0 else lj=lj+1 end end; if keyJustPressed('ui_up') or keyJustPressed('ui_down') then lj=(lj+2)%6+1 end
    for i,P in ipairs(LP) do if (mov or clic) and dentro(P[1]-90,P[2]-130,180,195) then lj=i; if clic then ljPinta(); ljCompra(); return end end end
    if v~=lj then playSound('scrollMenu',.5); ljPinta(); vend1=true; ljOlha() end
    if keyJustPressed('accept') then ljCompra() elseif keyJustPressed('back') or (not TOQ and mouseClicked('right')) then volta() end
    return
  end
  if fpOn then
    local n=#MUS; local i=fpI
    if keyboardJustPressed('Q') then fpDif(-1) elseif keyboardJustPressed('E') then fpDif(1) end
    if n>0 then if keyJustPressed('ui_left') then fpVai((i-2)%n+1) elseif keyJustPressed('ui_right') then fpVai(i%n+1) elseif keyJustPressed('ui_down') then fpSobe(1) elseif keyJustPressed('ui_up') then fpSobe(-1) end end
    if clic then
      for k=1,n do local x,y=fpPos(k); if dentro(x,y,142,166) then if k==fpI then fpJoga() else fpVai(k) end; return end end
      if n>0 then if dentro(942,524,296,40) then fpDif(mx<1090 and -1 or 1) elseif dentro(942,586,296,64) then fpJoga(); return end end
    end
    if keyJustPressed('accept') then fpJoga() elseif keyJustPressed('back') or (not TOQ and mouseClicked('right')) then volta() end
    return
  end
  if aberta then
    if #linhas>0 then
      local v=si; if keyJustPressed('ui_up') then si=(si-2)%#linhas+1 end; if keyJustPressed('ui_down') then si=si%#linhas+1 end
      for i,l in ipairs(linhas) do if (mov or clic) and dentro(330,l[2]-6,620,l[4]+16) then si=i; if clic then pinta(); l[3](); return end end end
      if v~=si then playSound('scrollMenu',.5); pinta() end
      if keyJustPressed('accept') and linhas[si] then linhas[si][3](); return end
    end
    if keyJustPressed('back') or (not TOQ and mouseClicked('right')) then volta() end
    return
  end
  if keyJustPressed('ui_left') then escolhe((cur-2)%#ID+1,-1) end
  if keyJustPressed('ui_right') then escolhe(cur%#ID+1,1) end
  if clic then if mx<330 then escolhe((cur-2)%#ID+1,-1) elseif mx>950 then escolhe(cur%#ID+1,1) elseif my>120 then entra(); return end end
  if keyJustPressed('accept') then entra(); return end
  if keyJustPressed('back') then saindo=true; playSound('cancelMenu',.7); runHaxeCode('import flixel.FlxG; FlxG.mouse.load(); return null;'); setPropertyFromClass('flixel.FlxG','mouse.visible',false); setPropertyFromClass('states.PlayState','isStoryMode',true); exitSong(false) end
end
function onBeatHit() if on and curBeat%2==0 then for _,k in ipairs({'steph','kaua','raf'}) do if k~=AM[ID[cur]] or getProperty(k..'.animation.curAnim.finished') then setProperty(k..'.specialAnim',false); callMethod(k..'.playAnim',{'idle',true}) end end end end
function onTimerCompleted(n)
  if not on then return end
  if n=='iafim' then setPropertyFromClass('flixel.FlxG','mouse.visible',not TOQ); removeLuaSprite('ia',true); for i=1,3 do removeLuaText('ia'..i,true) end end
  if n=='chega' then mxa,mya=getMouseX('other'),getMouseY('other'); entrou=1 end
  if n=='monta' and aberta then monta() end
  if n=='ajv' then setTextColor('aj','E4E8F0'); setTextString('aj',t('shd')) end
  if n=='rbf' then removeLuaText('rb_g',true); rbG=false end
  if string.sub(n,1,6)=='tj_toc' then playSound('subst_bloco',.5); if n=='tj_toc4' then cameraShake('other',.006,.25) end end
  if n=='tj_meio' then if tjAc then tjAc() end; if not alvoSai then tjPoe('sai'); runTimer('tj_fim',.84) else setObjectOrder('tj',9999) end end
  if n=='tj_fim' then if luaSpriteExists('tj') then removeLuaSprite('tj',true) end; saindo=false end
  if n=='semvai' then transicao('sangue',function() alvoSai=true; runTimer('vai',.10) end) end
  if n=='vai' then
    setPropertyFromClass('flixel.FlxG','mouse.visible',false); setPropertyFromClass('states.PlayState','storyDifficulty',dif-1)
    if alvoS then salvaD('cena',''); runHaxeCode("PlayState.isStoryMode=true; PlayState.storyWeek="..(ss-1).."; PlayState.storyPlaylist="..(ss==2 and "['Server Lobby','Voice Call','Hold On','Delete']" or "['Server Lobby','Normal Match','Reconnected','Dont Leave','Full Servers']").."; PlayState.campaignScore=0; PlayState.campaignMisses=0;"); vai=true; setProperty('cpuControlled',true); callMethod('endSong',{})
    else setPropertyFromClass('states.PlayState','isStoryMode',false); loadSong(alvoM,dif-1) end
  end
end
function onPause() if on then return Function_Stop end end
function onSongStart() if on then runHaxeCode("import flixel.FlxG; if(FlxG.sound.music!=null){ FlxG.sound.music.looped=true; FlxG.sound.music.onComplete=null; }") end end -- a musica da praca da a volta sozinha
function onEndSong() if on and not vai then loadSong('Server Lobby',1); return Function_Stop end end
function onGameOver() if on then return Function_Stop end end
