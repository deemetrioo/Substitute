package backend;

import openfl.display.BitmapData;
import openfl.media.Sound;
#if sys
import sys.FileSystem;
import sys.io.File;
import sys.thread.Lock;
import sys.thread.Mutex;
import sys.thread.Thread;
#end

/**
 * Abre as imagens e os sons de uma musica (ou da praca) todos de uma vez, usando todos os nucleos do processador,
 * antes de ela comecar. A lista fica em data/<musica>/precarga.txt. O que nao estiver na lista carrega como sempre.
 */
class Precarga
{
	#if sys
	/** abertas em segundo plano, esperando alguem pedir (linhas que comecam com ~) */
	static var prontas:Map<String, BitmapData> = [];
	static var vez:Int = 0;
	static var trincoP:Mutex = new Mutex();

	public static function pega(f:String):BitmapData
	{
		trincoP.acquire();
		var b:BitmapData = prontas.get(f);
		if(b != null) prontas.remove(f);
		trincoP.release();
		return b;
	}

	static function depois(l:Array<String>):Void
	{
		trincoP.acquire();
		prontas = [];
		var minha:Int = ++vez;
		trincoP.release();
		if(l.length < 1) return;
		Thread.create(function()
		{
			Sys.sleep(.6);
			for(f in l)
			{
				if(minha != vez) return;
				var b:BitmapData = null;
				try { b = BitmapData.fromFile(f); } catch(e:Dynamic) {}
				trincoP.acquire();
				if(minha == vez && b != null) prontas.set(f, b);
				trincoP.release();
			}
		});
	}
	#end

	public static function carrega(musica:String):Void
	{
		#if sys
		var fundo:Array<String> = [];
		var lista:String = Paths.modFolders('data/$musica/precarga.txt');
		if(!FileSystem.exists(lista)) { depois(fundo); return; }
		var fila:Array<String> = [];
		for(l in File.getContent(lista).split('\n'))
		{
			l = l.trim();
			if(l == '') continue;
			if(l.charAt(0) == '~') { fundo.push(l.substr(1)); continue; }
			if(l.endsWith('.png')) { if(Paths.currentTrackedAssets.exists(chave(l))) { Paths.localTrackedAssets.push(chave(l)); continue; } }
			else if(Paths.currentTrackedSounds.exists(l)) { Paths.localTrackedAssets.push(l); continue; }
			if(FileSystem.exists(l)) fila.push(l);
		}
		depois(fundo);
		if(fila.length < 1) return;

		var imgs:Map<String, BitmapData> = [];
		var sons:Map<String, Sound> = [];
		var trinco:Mutex = new Mutex();
		var fim:Lock = new Lock();
		var prox:Int = 0;
		function trabalha()
		{
			while(true)
			{
				trinco.acquire();
				var f:String = prox < fila.length ? fila[prox++] : null;
				trinco.release();
				if(f == null) return;
				try
				{
					if(f.endsWith('.png'))
					{
						var b:BitmapData = BitmapData.fromFile(f);
						trinco.acquire();
						imgs.set(f, b);
						trinco.release();
					}
					else
					{
						var s:Sound = Sound.fromFile(f);
						trinco.acquire();
						sons.set(f, s);
						trinco.release();
					}
				}
				catch(e:Dynamic) {}
			}
		}
		var n:Int = Std.int(Math.max(1, Math.min(4, states.LoadingState.getCPUThreadsCount())));
		if(n > fila.length) n = fila.length;
		for(i in 1...n) Thread.create(function() { trabalha(); fim.release(); });
		trabalha();
		for(i in 1...n) fim.wait();

		for(f in fila)
		{
			if(f.endsWith('.png'))
			{
				var b:BitmapData = imgs.get(f);
				if(b != null) Paths.cacheBitmap(chave(f), null, b);
			}
			else
			{
				var s:Sound = sons.get(f);
				if(s == null) continue;
				Paths.currentTrackedSounds.set(f, s);
				Paths.localTrackedAssets.push(f);
			}
		}
		#end
	}

	static function chave(f:String):String
	{
		var p:Int = f.indexOf('images/');
		return p < 0 ? f : f.substr(p);
	}
}
