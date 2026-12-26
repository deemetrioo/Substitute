package substates;

import backend.Highscore;
import backend.Song;

import flixel.group.FlxSpriteGroup;
import flixel.util.FlxSpriteUtil;
import states.StoryMenuState;
import states.FreeplayState;
import options.OptionsState;

typedef Botao = {x:Float, y:Float, w:Float, h:Float, faz:Void->Void, ?brilho:FlxSprite, ?grupo:FlxSpriteGroup}

/** Pause inspirado no menu de ESC do Roblox: abas em cima, conteudo no meio e tres botoes embaixo. */
class PauseSubState extends MusicBeatSubstate
{
	public static var songName:String = null;

	static var TXT:Map<String, Array<String>> = [
		'English' => ['Players','Settings','Help','Restart','Leave','Resume','Volume','Difficulty','More settings','Add Friend','Are you sure you want to leave the game?','Leave','Stay','Hit the arrows','Dodge / hold your breath','Fullscreen','Pause','Friends','Offline','Volume keys'],
		'Português' => ['Jogadores','Ajustes','Ajuda','Reiniciar','Sair','Voltar','Volume','Dificuldade','Mais ajustes','Adicionar','Tem certeza que quer sair do jogo?','Sair','Ficar','Acertar as setas','Desviar / prender a respiração','Tela cheia','Pausar','Amigos','Offline','Teclas de volume'],
		'Español' => ['Jugadores','Ajustes','Ayuda','Reiniciar','Salir','Volver','Volumen','Dificultad','Más ajustes','Agregar','¿Seguro que quieres salir del juego?','Salir','Quedarse','Acertar las flechas','Esquivar / aguantar la respiración','Pantalla completa','Pausa','Amigos','Desconectado','Teclas de volumen'],
		'Français' => ['Joueurs','Réglages','Aide','Recommencer','Quitter','Reprendre','Volume','Difficulté','Plus de réglages','Ajouter','Voulez-vous vraiment quitter le jeu ?','Quitter','Rester','Toucher les flèches','Esquiver / retenir son souffle','Plein écran','Pause','Amis','Hors ligne','Touches de volume'],
		'Deutsch' => ['Spieler','Optionen','Hilfe','Neustart','Verlassen','Weiter','Lautstärke','Schwierigkeit','Mehr Optionen','Hinzufügen','Willst du das Spiel wirklich verlassen?','Verlassen','Bleiben','Pfeile treffen','Ausweichen / Luft anhalten','Vollbild','Pause','Freunde','Offline','Lautstärketasten'],
		'Italiano' => ['Giocatori','Opzioni','Aiuto','Ricomincia','Esci','Riprendi','Volume','Difficoltà','Altre opzioni','Aggiungi','Vuoi davvero uscire dal gioco?','Esci','Resta','Colpire le frecce','Schivare / trattenere il respiro','Schermo intero','Pausa','Amici','Offline','Tasti volume'],
		'Русский' => ['Игроки','Настройки','Помощь','Заново','Выйти','Вернуться','Громкость','Сложность','Ещё настройки','Добавить','Точно выйти из игры?','Выйти','Остаться','Попадать по стрелкам','Уклониться / задержать дыхание','Полный экран','Пауза','Друзья','Не в сети','Клавиши громкости']
	];
	// quem aparece em cada musica: nome, foto, situacao (eu, amigo, fora, nada). o monstro nao e jogador
	static var EST:Array<String> = ['Estefv666', 'icon-estevao', 'eu'];
	static var GENTE:Map<String, Array<Array<String>>> = [
		'normal-match' => [EST, ['GhostyRafa','icon-rafael','amigo'], ['Tetxxs','icon-stephani','amigo'], ['KCMGCM','icon-kaua','amigo']],
		'reconnected' => [EST, ['GhostyRafa','icon-falso','amigo'], ['Tetxxs','icon-stephani','amigo'], ['KCMGCM','icon-kaua','amigo']],
		'dont-leave' => [EST, ['Tetxxs','icon-stephani','amigo'], ['KCMGCM','icon-kaua','amigo']],
		'full-servers' => [EST, ['Tetxxs','icon-stephani','amigo'], ['KCMGCM','icon-kaua','amigo']],
		'voice-call' => [EST, ['KCMGCM','icon-kaua','amigo']],
		'hold-on' => [EST, ['KCMGCM','icon-kaua','amigo']],
		'delete' => [EST],
		'player-2' => [['ghost3268901','pf-ela','eu'], ['jpfmcarneid','pf-ele','amigo']],
		'replay' => [['ghost3268901','pf-ela','eu'], ['jpfmcarneid','pf-ele','fora']],
		'restart' => [['vascao456','pf-vasc','eu']],
		'am-i-him' => [EST, ['ghost3268901','pf-ela','nada']],
		'good-game' => [EST],
		'nao-choras' => [['Boyfriend','pf-bf','eu'], ['NaoChoras','pf-chora','nada'], ['Tree','pf-arv','nada'], ['Tree (2)','pf-arv','amigo']]
	];

	var T:Array<String>;
	var painel:FlxSpriteGroup;
	var corpo:FlxSpriteGroup;
	var aviso:FlxSpriteGroup;
	var abaLinha:FlxSprite;
	var botoes:Array<Botao> = [];
	var botoesCorpo:Array<Botao> = [];
	var botoesAviso:Array<Botao> = [];
	var abaTxt:Array<FlxText> = [];
	var aba:Int = 0;
	var linha:Int = 0;
	var dif:Int = 0;
	var mouseAntes:Bool;
	var trava:Float = .12;
	var volBarras:Array<FlxSprite> = [];
	var difTxt:FlxText;
	var selo:FlxSprite;
	var escolheSair:Int = 1;

	override function create()
	{
		var lg:Dynamic = psychlua.LuaUtils.getModSetting('language', Mods.JOGO);
		T = TXT.exists(lg) ? TXT.get(lg) : TXT.get('English');
		dif = PlayState.storyDifficulty;
		cameras = [FlxG.cameras.list[FlxG.cameras.list.length - 1]];

		mouseAntes = FlxG.mouse.visible;
		#if !mobile
		var seta = Paths.image('subst/mouse');
		if(seta != null) FlxG.mouse.load(seta.bitmap, 1, 0, 0);
		FlxG.mouse.visible = !backend.Toque.ligado;
		#end

		var bg:FlxSprite = new FlxSprite().makeGraphic(1, 1, FlxColor.BLACK);
		bg.scale.set(FlxG.width, FlxG.height);
		bg.updateHitbox();
		bg.alpha = 0;
		bg.scrollFactor.set();
		add(bg);
		FlxTween.tween(bg, {alpha: 0.62}, 0.18);

		painel = new FlxSpriteGroup();
		painel.scrollFactor.set();
		add(painel);
		painel.add(caixa(180, 54, 920, 52, 0xE6232527, 8));
		var LA:Float = 920 / 3;
		for(i in 0...3)
		{
			var t = texto(T[i], 180 + LA * i, 66, LA, 24, CENTER);
			abaTxt.push(t);
			painel.add(t);
			botoes.push({x: 180 + LA * i, y: 54, w: LA, h: 52, faz: function() vaiAba(i)});
		}
		abaLinha = new FlxSprite(180, 102).makeGraphic(Std.int(LA), 4, 0xFF00A2FF);
		painel.add(abaLinha);
		painel.add(texto(PlayState.SONG.song + '   ' + Difficulty.getString(null, false), 180, 26, 920, 16, LEFT, 0xFFB8BCC4));

		var nomes = [['R', T[3]], ['L', T[4]], ['ESC', T[5]]];
		var fz = [function() restartSong(), function() pergunta(true), function() fecha()];
		for(i in 0...3)
		{
			var x:Float = 180 + i * 313;
			painel.add(caixa(x, 604, 294, 62, 0xE6232527, 10, 0xFF8E9096));
			var b = caixa(x, 604, 294, 62, 0x40FFFFFF, 10);
			b.visible = false;
			painel.add(b);
			var lt:Float = i == 2 ? 54 : 34;
			painel.add(caixa(x + 16, 618, lt, 34, 0xFFE9EAEC, 6));
			painel.add(texto(nomes[i][0], x + 16, 624, lt, 18, CENTER, 0xFF232527));
			painel.add(texto(nomes[i][1], x + 24 + lt, 621, 294 - lt - 36, 23, CENTER));
			botoes.push({x: x, y: 604, w: 294, h: 62, faz: fz[i], brilho: b});
		}

		corpo = new FlxSpriteGroup();
		corpo.scrollFactor.set();
		add(corpo);
		vaiAba(0, false);

		painel.y = -40;
		FlxTween.tween(painel, {y: 0}, 0.2, {ease: FlxEase.quartOut});
		super.create();
	}

	function caixa(x:Float, y:Float, w:Float, h:Float, cor:FlxColor, r:Float, ?borda:FlxColor):FlxSprite
	{
		var s:FlxSprite = new FlxSprite(x, y).makeGraphic(Std.int(w), Std.int(h), FlxColor.TRANSPARENT, true);
		if(borda != null) FlxSpriteUtil.drawRoundRect(s, 1, 1, w - 2, h - 2, r * 2, r * 2, cor, {thickness: 1.6, color: borda});
		else FlxSpriteUtil.drawRoundRect(s, 0, 0, w, h, r * 2, r * 2, cor);
		s.scrollFactor.set();
		s.antialiasing = ClientPrefs.data.antialiasing;
		return s;
	}

	function texto(s:String, x:Float, y:Float, w:Float, tam:Int, al:FlxTextAlign, cor:FlxColor = FlxColor.WHITE):FlxText
	{
		var t:FlxText = new FlxText(x, y, w, s, tam);
		t.setFormat(Paths.font('roblox.ttf'), tam, cor, al);
		t.wordWrap = false;
		t.scrollFactor.set();
		t.antialiasing = ClientPrefs.data.antialiasing;
		return t;
	}

	function limpa(g:FlxSpriteGroup)
	{
		while(g.members.length > 0)
		{
			var o = g.members[0];
			g.remove(o, true);
			o.destroy();
		}
	}

	function vaiAba(n:Int, som:Bool = true)
	{
		aba = FlxMath.wrap(n, 0, 2);
		linha = 0;
		for(i => t in abaTxt) t.alpha = i == aba ? 1 : .6;
		FlxTween.cancelTweensOf(abaLinha);
		FlxTween.tween(abaLinha, {x: 180 + aba * 920 / 3}, som ? .16 : .001, {ease: FlxEase.quartOut});
		if(som) FlxG.sound.play(Paths.sound('scrollMenu'), .4);
		limpa(corpo);
		botoesCorpo = [];
		volBarras = [];
		difTxt = null;
		selo = null;
		switch(aba)
		{
			case 0: abaJogadores();
			case 1: abaAjustes();
			case 2: abaAjuda();
		}
	}

	function abaJogadores()
	{
		var l = GENTE.get(Paths.formatToSongPath(PlayState.SONG.song));
		if(l == null) l = GENTE.get('normal-match');
		for(i => g in l)
		{
			var y:Float = 128 + i * 82;
			var fora:Bool = g[2] == 'fora';
			corpo.add(caixa(180, y, 920, 72, fora ? 0x99303234 : 0xCC393B3D, 8));
			corpo.add(caixa(192, y + 8, 56, 56, 0xFF1B1C1E, 28));
			var foto:FlxSprite = null;
			if(g[1].contains('-'))
			{
				var icone:Bool = g[1].startsWith('icon-');
				foto = new FlxSprite(195, y + 11).loadGraphic(Paths.image('icons/' + g[1]), icone, icone ? 150 : 0, icone ? 150 : 0);
				foto.setGraphicSize(50, 50);
				foto.updateHitbox();
				foto.scrollFactor.set();
				foto.antialiasing = ClientPrefs.data.antialiasing;
			}
			else foto = caixa(196, y + 12, 48, 48, FlxColor.fromString('#' + g[1]), 24);
			if(fora) { foto.color = 0xFF707070; foto.alpha = .7; }
			corpo.add(foto);
			if(!g[1].contains('-')) corpo.add(texto(g[0].charAt(0).toUpperCase(), 196, y + 21, 48, 24, CENTER));
			corpo.add(texto(g[0], 268, y + 22, 420, 24, LEFT, fora ? 0xFF85888E : 0xFFFFFFFF));
			switch(g[2])
			{
				case 'nada':
					corpo.add(caixa(858, y + 16, 226, 40, 0xFF00A2FF, 8));
					corpo.add(texto(T[9], 858, y + 26, 226, 17, CENTER));
				case 'amigo':
					corpo.add(caixa(858, y + 16, 226, 40, 0x00000000, 8, 0xFF8E9096));
					corpo.add(texto(T[17], 858, y + 26, 226, 17, CENTER));
				case 'fora':
					corpo.add(texto(T[18], 858, y + 26, 226, 17, CENTER, 0xFF85888E));
			}
		}
	}

	function abaAjustes()
	{
		selo = caixa(180, 0, 920, 72, 0x30FFFFFF, 8);
		for(i in 0...3)
		{
			var y:Float = 128 + i * 82;
			corpo.add(caixa(180, y, 920, 72, 0xCC393B3D, 8));
			corpo.add(texto(T[6 + i], 208, y + 23, 400, 24, LEFT));
			if(i < 2)
			{
				corpo.add(texto('<', 620, y + 17, 40, 32, CENTER));
				corpo.add(texto('>', 1044, y + 17, 40, 32, CENTER));
				botoesCorpo.push({x: 600, y: y, w: 76, h: 72, faz: function() { linha = i; muda(-1); }});
				botoesCorpo.push({x: 1024, y: y, w: 76, h: 72, faz: function() { linha = i; muda(1); }});
			}
			else
			{
				corpo.add(texto('>', 1044, y + 17, 40, 32, CENTER));
				botoesCorpo.push({x: 180, y: y, w: 920, h: 72, faz: function() { linha = 2; muda(1); }});
			}
		}
		for(k in 0...10)
		{
			var b = caixa(672 + k * 36, 146, 32, 36, 0xFFFFFFFF, 3);
			volBarras.push(b);
			corpo.add(b);
		}
		difTxt = texto('', 672, 233, 360, 24, CENTER);
		corpo.add(difTxt);
		corpo.add(selo);
		pinta();
	}

	function pinta()
	{
		for(k => b in volBarras) b.color = (!FlxG.sound.muted && k < Math.round(FlxG.sound.volume * 10)) ? 0xFF00A2FF : 0xFF55585C;
		if(difTxt != null) difTxt.text = Difficulty.getString(dif, false) + (dif != PlayState.storyDifficulty ? '   [ENTER]' : '');
		if(selo != null) selo.y = 128 + linha * 82;
	}

	function muda(d:Int)
	{
		switch(linha)
		{
			case 0:
				FlxG.sound.muted = false;
				FlxG.sound.volume = FlxMath.bound(Math.round(FlxG.sound.volume * 10 + d) / 10, 0, 1);
				FlxG.sound.play(Paths.sound('scrollMenu'), .4);
			case 1:
				if(Difficulty.list.length > 1) dif = FlxMath.wrap(dif + d, 0, Difficulty.list.length - 1);
				FlxG.sound.play(Paths.sound('scrollMenu'), .4);
				#if mobile if(dif != PlayState.storyDifficulty) trocaDif(); #end
			case 2:
				abreOpcoes();
		}
		pinta();
	}

	function abaAjuda()
	{
		var tecla = function(a:String) { var k = ClientPrefs.keyBinds.get(a); return k == null ? '' : backend.InputFormatter.getKeyName(k[0]); };
		var l:Array<Array<String>> = [
			[T[13], tecla('note_left') + '  ' + tecla('note_down') + '  ' + tecla('note_up') + '  ' + tecla('note_right')],
			[T[14], 'SPACE'], [T[16], 'ESC'], [T[15], 'F11'], [T[19], '+   -']];
		for(i => q in l)
		{
			var y:Float = 128 + i * 82;
			corpo.add(caixa(180, y, 920, 72, 0xCC393B3D, 8));
			corpo.add(texto(q[0], 208, y + 23, 560, 24, LEFT));
			corpo.add(texto(q[1], 720, y + 23, 352, 24, RIGHT, 0xFFFFD84A));
		}
	}

	function pergunta(abre:Bool)
	{
		if(aviso != null)
		{
			remove(aviso, true);
			aviso.destroy();
			aviso = null;
			botoesAviso = [];
		}
		if(!abre) return;
		escolheSair = 1;
		FlxG.sound.play(Paths.sound('scrollMenu'), .4);
		aviso = new FlxSpriteGroup();
		aviso.scrollFactor.set();
		var f = new FlxSprite().makeGraphic(1, 1, 0xFF000000);
		f.scale.set(FlxG.width, FlxG.height);
		f.updateHitbox();
		f.alpha = .6;
		aviso.add(f);
		aviso.add(caixa(340, 250, 600, 220, 0xFF232527, 12, 0xFF8E9096));
		aviso.add(texto(T[10], 350, 300, 580, 24, CENTER));
		for(i in 0...2)
		{
			var x:Float = 380 + i * 270;
			aviso.add(caixa(x, 385, 250, 56, i == 0 ? 0xFF393B3D : 0xFF00A2FF, 8, 0xFF8E9096));
			var b = caixa(x, 385, 250, 56, 0x40FFFFFF, 8);
			b.visible = false;
			aviso.add(b);
			aviso.add(texto(T[11 + i], x, 400, 250, 23, CENTER));
			botoesAviso.push({x: x, y: 385, w: 250, h: 56, faz: i == 0 ? sai : function() pergunta(false), brilho: b});
		}
		add(aviso);
	}

	function fecha() close();

	override function update(elapsed:Float)
	{
		trava -= elapsed;
		super.update(elapsed);

		var l:Array<Botao> = aviso != null ? botoesAviso : botoes.concat(botoesCorpo);
		var mx:Float = FlxG.mouse.getScreenPosition(cameras[0]).x;
		var my:Float = FlxG.mouse.getScreenPosition(cameras[0]).y;
		var clicou:Botao = null;
		for(i => b in l)
		{
			var em:Bool = mx >= b.x && mx < b.x + b.w && my >= b.y && my < b.y + b.h;
			if(aviso != null && em && (FlxG.mouse.justMoved || FlxG.mouse.justPressed)) escolheSair = i;
			if(b.brilho != null) b.brilho.visible = aviso != null ? i == escolheSair : em;
			if(em && FlxG.mouse.justPressed && !backend.Toque.pegou) clicou = b;
		}
		if(trava > 0) return;
		if(clicou != null) { clicou.faz(); return; }

		if(aviso != null)
		{
			if(controls.UI_LEFT_P || controls.UI_RIGHT_P) { escolheSair = 1 - escolheSair; FlxG.sound.play(Paths.sound('scrollMenu'), .4); }
			if(controls.BACK) pergunta(false);
			else if(FlxG.keys.justPressed.ENTER || controls.ACCEPT) botoesAviso[escolheSair].faz();
			return;
		}
		if(controls.BACK) { fecha(); return; }
		if(FlxG.keys.justPressed.R) { restartSong(); return; }
		if(FlxG.keys.justPressed.L) { pergunta(true); return; }
		if(FlxG.keys.justPressed.E || FlxG.keys.justPressed.TAB) vaiAba(aba + 1);
		else if(FlxG.keys.justPressed.Q) vaiAba(aba - 1);
		else if(aba == 1)
		{
			if(controls.UI_DOWN_P || controls.UI_UP_P) { linha = FlxMath.wrap(linha + (controls.UI_DOWN_P ? 1 : -1), 0, 2); FlxG.sound.play(Paths.sound('scrollMenu'), .4); pinta(); }
			if(linha < 2 && (controls.UI_LEFT_P || controls.UI_RIGHT_P)) muda(controls.UI_RIGHT_P ? 1 : -1);
			else if(controls.ACCEPT)
			{
				if(linha == 2) abreOpcoes();
				else if(linha == 1 && dif != PlayState.storyDifficulty) trocaDif();
			}
			else if(linha == 2 && (controls.UI_LEFT_P || controls.UI_RIGHT_P)) vaiAba(aba + (controls.UI_RIGHT_P ? 1 : -1));
		}
		else if(controls.UI_RIGHT_P) vaiAba(aba + 1);
		else if(controls.UI_LEFT_P) vaiAba(aba - 1);
		else if(controls.ACCEPT) fecha();
	}

	function trocaDif()
	{
		var s:String = Paths.formatToSongPath(PlayState.SONG.song);
		try
		{
			Song.loadFromJson(Highscore.formatSong(s, dif), s);
			PlayState.storyDifficulty = dif;
			PlayState.changedDifficulty = true;
			restartSong();
		}
		catch(e:haxe.Exception)
		{
			dif = PlayState.storyDifficulty;
			FlxG.sound.play(Paths.sound('cancelMenu'));
			pinta();
		}
	}

	function abreOpcoes()
	{
		PlayState.instance.paused = true; // For lua
		PlayState.instance.vocals.volume = 0;
		PlayState.instance.canResync = false;
		OptionsState.onPlayState = true;
		MusicBeatState.switchState(new OptionsState());
	}

	function sai()
	{
		PlayState.deathCounter = 0;
		PlayState.seenCutscene = false;
		PlayState.instance.canResync = false;
		Mods.loadTopMod();
		MusicBeatState.switchState(new StoryMenuState()); // vira a praca
		PlayState.changedDifficulty = false;
		PlayState.chartingMode = false;
		FlxG.camera.followLerp = 0;
	}

	public static function restartSong(noTrans:Bool = false)
	{
		PlayState.instance.paused = true; // For lua
		FlxG.sound.music.volume = 0;
		PlayState.instance.vocals.volume = 0;
		if(noTrans)
		{
			FlxTransitionableState.skipNextTransIn = true;
			FlxTransitionableState.skipNextTransOut = true;
		}
		MusicBeatState.resetState();
	}

	override function destroy()
	{
		FlxG.mouse.visible = mouseAntes;
		super.destroy();
	}
}
