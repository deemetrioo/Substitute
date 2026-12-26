-- so pro teste: entra sozinho na musica e joga sozinho
local foi=false
function onUpdate()
  if songName=='Server Lobby' and not foi then foi=true; runTimer('zv',4) end
end
function onTimerCompleted(n) if n=='zv' then runHaxeCode("import states.PlayState; PlayState.isStoryMode=false; import backend.Difficulty; Difficulty.list=['Normal','Hard']; return null;"); setPropertyFromClass('states.PlayState','storyDifficulty',tonumber(os.getenv('SUBST_DIF'))); loadSong(os.getenv('SUBST_SONG'),tonumber(os.getenv('SUBST_DIF'))) end end
function onSongStart() if songName~='Server Lobby' then setProperty('cpuControlled',true) end end
