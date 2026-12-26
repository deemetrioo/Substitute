package states;

import flixel.FlxState;

/** aviso do celular: aparece uma vez, antes da tela de titulo */
class AvisoCelular extends FlxState
{
	static final TXT:Map<String, Array<String>> = [
		'en' => ['MOBILE VERSION', 'This is a port of the PC game.\nSome moments can\'t happen on a phone, like the game window bouncing around the screen or something grabbing it from outside.\n\nThe songs, the story and everything else are all here.', 'TAP TO CONTINUE'],
		'pt' => ['VERSÃO DE CELULAR', 'Este é um port do jogo de PC.\nAlguns momentos não acontecem no celular, como a janela do jogo quicando pela tela ou alguma coisa agarrando ela pelo lado de fora.\n\nAs músicas, a história e todo o resto estão aqui.', 'TOQUE PARA CONTINUAR'],
		'es' => ['VERSIÓN MÓVIL', 'Esta es una adaptación del juego de PC.\nAlgunos momentos no ocurren en el móvil, como la ventana del juego rebotando por la pantalla o algo agarrándola desde fuera.\n\nLas canciones, la historia y todo lo demás están aquí.', 'TOCA PARA CONTINUAR'],
		'fr' => ['VERSION MOBILE', 'Ceci est un portage du jeu PC.\nCertains moments n\'existent pas sur mobile, comme la fenêtre du jeu qui rebondit sur l\'écran ou quelque chose qui l\'attrape de l\'extérieur.\n\nLes chansons, l\'histoire et tout le reste sont là.', 'TOUCHE POUR CONTINUER'],
		'de' => ['MOBILE VERSION', 'Dies ist eine Portierung des PC-Spiels.\nManche Momente gibt es am Handy nicht, zum Beispiel das springende Spielfenster oder etwas, das es von außen packt.\n\nSongs, Geschichte und alles andere sind dabei.', 'TIPPEN ZUM FORTFAHREN'],
		'it' => ['VERSIONE MOBILE', 'Questo è un port del gioco per PC.\nAlcuni momenti non accadono sul telefono, come la finestra che rimbalza sullo schermo o qualcosa che la afferra da fuori.\n\nCanzoni, storia e tutto il resto ci sono.', 'TOCCA PER CONTINUARE'],
		'ru' => ['МОБИЛЬНАЯ ВЕРСИЯ', 'Это порт игры с ПК.\nНекоторых моментов на телефоне нет: окно игры не прыгает по экрану, и никто не хватает его снаружи.\n\nПесни, история и всё остальное на месте.', 'НАЖМИ, ЧТОБЫ ПРОДОЛЖИТЬ']
	];

	public static function falta():Bool
		return backend.Toque.ligado && FlxG.save.data.avisoCelular != true;

	var t:Float = 0;
	var toca:FlxText;

	override function create()
	{
		super.create();
		var l:String = openfl.system.Capabilities.language;
		var q = TXT.exists(l) ? TXT.get(l) : TXT.get('en');
		texto(q[0], 130, 44, 0xFFFF4A3A);
		texto(q[1], 230, 28, 0xFFFFFFFF);
		toca = texto(q[2], 600, 24, 0xFFB8BCC4);
	}

	function texto(s:String, y:Float, tam:Int, cor:FlxColor):FlxText
	{
		var x:FlxText = new FlxText(140, y, 1000, s, tam);
		x.setFormat(Paths.font('roblox.ttf'), tam, cor, CENTER);
		x.antialiasing = true;
		add(x);
		return x;
	}

	override function update(e:Float)
	{
		super.update(e);
		t += e;
		toca.alpha = t < 1 ? 0 : .55 + .45 * Math.sin(t * 4);
		if(t > 1 && (FlxG.mouse.justPressed || FlxG.mouse.justReleased || FlxG.keys.justPressed.ENTER))
		{
			FlxG.save.data.avisoCelular = true;
			FlxG.save.flush();
			FlxG.switchState(new TitleState());
		}
	}
}
