-- memoria: depois que a imagem ja esta na placa de video, a copia dela na RAM so ocupa espaco.
-- manda tudo pra placa no carregamento (nada engasga quando um personagem novo aparece) e solta a copia.
local vez=0
local function solta()
  runHaxeCode([[
    import backend.Paths; import flixel.FlxG;
    import openfl.display.BitmapData; var ctx=FlxG.stage.context3D; var mini=getVar('miniSup'); if(mini==null){ var mb=new BitmapData(2,2,true,0); mini=mb.getSurface(); setVar('miniSup',mini); setVar('miniBmp',mb); }
    if(ctx!=null) for(k in Paths.currentTrackedAssets.keys()){
      var g=Paths.currentTrackedAssets.get(k); if(g==null) continue; var b=g.bitmap;
      if(b==null || b.image==null || !b.readable || b.width*b.height<200000) continue;
      try{
        b.lock(); if(b.__texture==null){ b.image.premultiplied=true; b.getTexture(ctx); }
        if(b.__texture!=null){ b.disposeImage(); if(b.image!=null) b.image.data=null; b.image=null; b.readable=true; b.__surface=mini; } // superficie de mentira: em tela cheia o jogo consulta a imagem na RAM e fechava
      }catch(e:Dynamic){}
    }
  ]])
end
local function devolve() -- so Linux: entrega ao sistema a memoria que ja foi solta (em outros sistemas nao faz nada)
  pcall(function() local ffi=require('ffi'); if ffi.os~='Linux' then return end; pcall(ffi.cdef,'int malloc_trim(size_t);'); ffi.C.malloc_trim(0) end)
end
function onCreatePost() solta() end
function onUpdatePost(e)
  if vez<2 then vez=vez+1; if vez==2 then solta(); runHaxeCode('import openfl.system.System; System.gc();'); devolve() end end
end
-- tira da memoria personagem que nao aparece mais nesta musica
function dispensa(lado,nomes)
  setVar('dsp_l',lado); setVar('dsp_n',nomes)
  runHaxeCode([[
    import backend.Paths; import flixel.FlxG;
    var dad=getVar('dsp_l')=='dad'; var mapa=dad?game.dadMap:game.boyfriendMap; var grupo=dad?game.dadGroup:game.boyfriendGroup; var atual=dad?game.dad:game.boyfriend;
    for(n in getVar('dsp_n').split(',')){
      var c=mapa.get(n); if(c==null||c==atual) continue;
      mapa.remove(n); grupo.remove(c,true); var arqs=c.imageFile.split(','); c.destroy();
      for(a in arqs){ var fim='images/'+StringTools.trim(a)+'.png';
        var achou=null; for(k in Paths.currentTrackedAssets.keys()) if(k==StringTools.trim(a)||StringTools.endsWith(k,fim)||StringTools.endsWith(k,'images/'+StringTools.trim(a))) achou=k;
        if(achou!=null){ var g=Paths.currentTrackedAssets.get(achou); Paths.currentTrackedAssets.remove(achou); Paths.localTrackedAssets.remove(achou); if(g!=null){ if(g.bitmap!=null&&g.bitmap.__texture!=null) g.bitmap.__texture.dispose(); FlxG.bitmap.remove(g); } }
      }
    }
  ]])
  devolve()
end
