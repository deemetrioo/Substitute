package states;

#if mobile
import sys.FileSystem;
import sys.io.File;
import flixel.FlxState;

/** celular: na primeira vez, copia os arquivos de dentro do app pra pasta dele, que e de onde o jogo le */
class Instala extends FlxState
{
	static inline var VERSAO:String = '1.0.0-2';
	static inline var MARCA:String = 'instalado.txt';

	public static function falta():Bool
		return !FileSystem.exists(MARCA) || File.getContent(MARCA) != VERSAO;

	var lista:Array<String> = [];
	var n:Int = 0;
	var barra:FlxSprite;
	var txt:FlxText;
	var erro:Bool = false;

	override function create()
	{
		super.create();
		if(!falta()) { pronto(); return; }
		for(id in openfl.utils.Assets.list())
			if((id.startsWith('dados/') || id.startsWith('assets/')) && !id.endsWith('/')) lista.push(id);
		var f = new FlxSprite(240, 400).makeGraphic(800, 14, 0xFF2A2C30);
		add(f);
		barra = new FlxSprite(240, 400).makeGraphic(800, 14, 0xFF00A2FF);
		barra.origin.set(0, 0);
		barra.scale.x = 0;
		add(barra);
		txt = new FlxText(0, 330, 1280, 'SUBSTITUTE', 26);
		txt.alignment = CENTER;
		add(txt);
	}

	override function update(e:Float)
	{
		super.update(e);
		if(erro) return;
		var t:Float = haxe.Timer.stamp();
		try
		{
			while(n < lista.length && haxe.Timer.stamp() - t < .03)
			{
				var id = lista[n++];
				// le direto do pacote: pelo tipo (fonte, som) o Assets nao devolve o arquivo cru
				var onde:String = lime.utils.Assets.getPath(id);
				if(onde == null || onde == '') onde = id; // fonte nao tem caminho no manifesto, mas o arquivo esta no pacote
				var b:haxe.io.Bytes = null;
				try { b = lime.utils.Bytes.fromFile(onde); } catch(x:Dynamic) {}
				if(b == null) continue;
				if(FileSystem.exists(id) && FileSystem.stat(id).size == b.length && !id.endsWith('.lua') && !id.endsWith('.json')) continue;
				FileSystem.createDirectory(haxe.io.Path.directory(id));
				File.saveBytes(id, b);
			}
		}
		catch(x:Dynamic)
		{
			erro = true;
			txt.text = 'Not enough storage space.\nSem espaco no celular. Libere uns 700 MB e abra de novo.\n\n$x';
			return;
		}
		barra.scale.x = lista.length > 0 ? n / lista.length : 1;
		txt.text = 'SUBSTITUTE\n' + Std.int(barra.scale.x * 100) + '%';
		if(n >= lista.length)
		{
			File.saveContent(MARCA, VERSAO);
			pronto();
		}
	}

	/** no Android a fonte nao abre pelo caminho: carrega os bytes e registra */
	static function fontes()
	{
		for(pasta in ['assets/fonts/', 'dados/' + Mods.JOGO + '/fonts/'])
		{
			if(!FileSystem.exists(pasta)) continue;
			for(f in FileSystem.readDirectory(pasta))
			{
				if(!f.toLowerCase().endsWith('.ttf') && !f.toLowerCase().endsWith('.otf')) continue;
				try
				{
					var fonte = openfl.text.Font.fromBytes(File.getBytes(pasta + f));
					if(fonte == null) continue;
					@:privateAccess fonte.__fontPath = pasta + f;
					// na frente: o programa ja registra uma com o mesmo nome, mas vazia
					@:privateAccess openfl.text.Font.__registeredFonts.insert(0, fonte);
					@:privateAccess openfl.text.Font.__fontByName.set(fonte.fontName, fonte);
					openfl.utils.Assets.cache.setFont(pasta + f, fonte);
				}
				catch(e:Dynamic) trace('fonte $f: $e');
			}
		}
	}

	public static function pronto()
	{
		fontes();
		Mods.pushGlobalMods();
		Mods.loadTopMod();
		#if ACHIEVEMENTS_ALLOWED Achievements.reloadList(); #end
		FlxG.switchState(AvisoCelular.falta() ? new AvisoCelular() : new TitleState());
	}
}
#end
