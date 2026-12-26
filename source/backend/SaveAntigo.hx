package backend;

#if desktop
import sys.FileSystem;
import sys.io.File;
#end

/** quem ja jogava pela pasta mods continua de onde parou: copia o save do Psych Engine uma unica vez */
class SaveAntigo
{
	public static function importa()
	{
		#if desktop
		try
		{
			var novo:String = haxe.io.Path.removeTrailingSlashes(lime.system.System.applicationStorageDirectory);
			var velho:String = haxe.io.Path.normalize(novo + '/../../ShadowMario/PsychEngine');
			if(FileSystem.exists(novo + '/funkin.sol') || !FileSystem.exists(velho + '/psychenginemods/substitute.sol')) return;
			for(f in ['funkin.sol', 'controls_v3.sol', 'psychenginemods/substitute.sol'])
				if(FileSystem.exists('$velho/$f'))
				{
					FileSystem.createDirectory(haxe.io.Path.directory('$novo/$f'));
					File.copy('$velho/$f', '$novo/$f');
				}
		}
		catch(e:Dynamic) trace('save antigo: $e');
		#end
	}
}
