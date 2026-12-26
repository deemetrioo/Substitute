-- so pro teste: entra sozinho na musica e joga sozinho
local foi=false
function onUpdate()
  if songName=='Server Lobby' and not foi then foi=true; runTimer('vai',1.5) end
end
function onTimerCompleted(n) if n=='vai' then runHaxeCode("import states.PlayState; PlayState.isStoryMode=false; return null;"); loadSong(os.getenv('SUBST_SONG'),tonumber(os.getenv('SUBST_DIF'))) end end
function onSongStart() if songName~='Server Lobby' then setProperty('cpuControlled',true) end end
