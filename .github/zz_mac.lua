-- so pro teste no Mac: pula pro momento da janela e tira as fotos daqui de dentro
local D=os.getenv('SUBST_FOTOS'); local n,foi,t=0,false,0
local function foto(x) os.execute('screencapture -x "'..D..'/'..x..'.png" &') end
function diag() local ok,r=pcall(function() local ffi=require('ffi'); pcall(ffi.cdef,'void* objc_getClass(const char*); void* sel_registerName(const char*); void objc_msgSend(void); void glGetIntegerv(unsigned int,int*); void glReadPixels(int,int,int,int,unsigned int,unsigned int,void*); const char* object_getClassName(void*);')
  local gl=ffi.load('/System/Library/Frameworks/OpenGL.framework/OpenGL'); local i=ffi.new('int[4]'); gl.glGetIntegerv(0x0D55,i); local a=i[0]; gl.glGetIntegerv(0x0BA2,i); local p=ffi.new('unsigned char[8]'); gl.glReadPixels(4,i[3]-4,1,1,0x1908,0x1401,p); gl.glReadPixels(i[2]/2,20,1,1,0x1908,0x1401,p+4)
  local o=ffi.load('/usr/lib/libobjc.A.dylib'); local m=ffi.cast('void*(*)(void*,void*)',o.objc_msgSend); local S=o.sel_registerName; local c=m(o.objc_getClass('NSOpenGLContext'),S('currentContext')); local v=m(c,S('view')); local w=m(v,S('window')); local l=m(v,S('layer'))
  local n=function(x) return x==nil and 'nil' or ffi.string(o.object_getClassName(x)) end
  return table.concat({'alfa',a,'tam',i[2],i[3],'topo',p[0],p[1],p[2],p[3],'meio',p[4],p[5],p[6],p[7],'vista',n(v),'camada',n(l),'janela',n(w),'fps',getPropertyFromClass('flixel.FlxG','elapsed')},' ') end)
  local f=io.open(D..'/diag.txt','a'); f:write(tostring(r),'\n'); f:close() end
local function vai(m,d,ms) runHaxeCode("import states.PlayState; PlayState.isStoryMode=false; import backend.Difficulty; Difficulty.list=['Normal','Hard']; PlayState.startOnTime="..ms.."; return null;"); setPropertyFromClass('states.PlayState','storyDifficulty',d); loadSong(m,d) end
function onUpdate(e) if songName=='Server Lobby' and not foi then foi=true; os.execute('touch "'..D..'/praca"'); runTimer('zf',2.5); runTimer('zv',5) end end
function onTimerCompleted(x) if x=='zf' then foto('a001') end; if x=='zv' then vai('Normal Match',0,28000) end end
function onSongStart() if songName~='Server Lobby' then setProperty('cpuControlled',true); foto(songName..'_000') end end
function onBeatHit()
  if songName=='Server Lobby' then return end
  local b=getSongPosition()/(stepCrochet*16)
  if songName=='Normal Match' then if b>20 and b<30.5 then n=n+1; if n%2==0 then foto('a'..(100+n)); if n%4==0 then diag() end end elseif b>=31 and not foi then foi=true; vai('Player 2',1,5000) end end
  if songName=='Player 2' then if b<19 then n=n+1; if b>7 and n%2==0 then foto('b'..(100+n)) end elseif not foi then foi=true; vai('Nao Choras',0,79000) end end
  if songName=='Nao Choras' then if b<56 then n=n+1; if n%2==0 then foto('c'..(100+n)) end elseif not foi then foi=true; os.execute('touch "'..D..'/fim"') end end
end
