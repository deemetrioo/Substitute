-- so pro teste no Mac: pula pro momento da janela e tira as fotos daqui de dentro
local D=os.getenv('SUBST_FOTOS'); local n,foi,t=0,false,0
local function foto(x) os.execute('screencapture -x "'..D..'/'..x..'.png" &') end
local function vai(m,d,ms) runHaxeCode("import states.PlayState; PlayState.isStoryMode=false; import backend.Difficulty; Difficulty.list=['Normal','Hard']; PlayState.startOnTime="..ms.."; return null;"); setPropertyFromClass('states.PlayState','storyDifficulty',d); loadSong(m,d) end
function onUpdate(e) if songName=='Server Lobby' and not foi then foi=true; os.execute('touch "'..D..'/praca"'); runTimer('zv',4) end end
function onTimerCompleted(x) if x=='zv' then vai('Normal Match',0,36375) end end
function onSongStart() if songName~='Server Lobby' then setProperty('cpuControlled',true); foto(songName..'_000') end end
function onBeatHit()
  if songName=='Server Lobby' then return end
  local b=getSongPosition()/(stepCrochet*16)
  if songName=='Normal Match' then if b>20 and b<30.5 then n=n+1; if n%2==0 then foto('a'..(100+n)) end elseif b>=31 and not foi then foi=true; vai('Player 2',1,14000) end end
  if songName=='Player 2' then if b<12 then n=n+1; foto('b'..(100+n)) elseif not foi then foi=true; os.execute('touch "'..D..'/fim"') end end
end
