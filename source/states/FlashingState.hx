package states;

import flixel.FlxSubState;

import flixel.effects.FlxFlicker;
import lime.app.Application;

class FlashingState extends MusicBeatState
{
	public static var leftState:Bool = false;

	static final TXT:Map<String, Array<String>> = [
		'en' => ['WARNING\n\nThis game has flashing lights.\nTurn them off?', 'Yes', 'No'],
		'pt' => ['ATENÇÃO\n\nEste jogo tem luzes piscando.\nQuer desligar?', 'Sim', 'Não'],
		'es' => ['ATENCIÓN\n\nEste juego tiene luces parpadeantes.\n¿Quieres apagarlas?', 'Sí', 'No'],
		'fr' => ['ATTENTION\n\nCe jeu contient des lumières clignotantes.\nLes désactiver ?', 'Oui', 'Non'],
		'de' => ['ACHTUNG\n\nDieses Spiel enthält blinkende Lichter.\nAusschalten?', 'Ja', 'Nein'],
		'it' => ['ATTENZIONE\n\nQuesto gioco ha luci lampeggianti.\nVuoi disattivarle?', 'Sì', 'No'],
		'ru' => ['ВНИМАНИЕ\n\nВ игре есть мигающий свет.\nОтключить его?', 'Да', 'Нет']
	];

	var isYes:Bool = true;
	var texts:FlxTypedSpriteGroup<FlxText>;
	var bg:FlxSprite;

	override function create()
	{
		super.create();

		bg = new FlxSprite().makeGraphic(FlxG.width, FlxG.height, FlxColor.BLACK);
		add(bg);

		texts = new FlxTypedSpriteGroup<FlxText>();
		texts.alpha = 0.0;
		add(texts);

		var l:String = openfl.system.Capabilities.language;
		var q:Array<String> = TXT.exists(l) ? TXT.get(l) : TXT.get('en');
		var warnText:FlxText = new FlxText(0, 0, FlxG.width, q[0]);
		warnText.setFormat(Paths.font("roblox.ttf"), 34, FlxColor.WHITE, CENTER);
		warnText.screenCenter(Y);
		warnText.y -= 60;
		texts.add(warnText);

		for (i in 0...2) {
			final button = new FlxText(340 + 320 * i, 440, 280, q[1 + i]);
			button.setFormat(Paths.font("roblox.ttf"), 38, FlxColor.WHITE, CENTER);
			texts.add(button);
		}

		FlxTween.tween(texts, {alpha: 1.0}, 0.5, {
			onComplete: (_) -> updateItems()
		});
	}

	override function update(elapsed:Float)
	{
		if(leftState) {
			super.update(elapsed);
			return;
		}
		var back:Bool = controls.BACK;
		if (controls.UI_LEFT_P || controls.UI_RIGHT_P) {
			FlxG.sound.play(Paths.sound("scrollMenu"), 0.7);
			isYes = !isYes;
			updateItems();
		}
		var clicou:Bool = false;
		if ((FlxG.mouse.justPressed || FlxG.mouse.justReleased) && FlxG.mouse.y > 400 && FlxG.mouse.y < 520 && texts.alpha >= 1) {
			isYes = FlxG.mouse.x < FlxG.width / 2;
			updateItems();
			clicou = true;
		}
		if (controls.ACCEPT || back || clicou) {
			leftState = true;
			FlxTransitionableState.skipNextTransIn = true;
			FlxTransitionableState.skipNextTransOut = true;
			if(!back) {
				ClientPrefs.data.flashing = !isYes;
				ClientPrefs.saveSettings();
				FlxG.sound.play(Paths.sound('confirmMenu'));
				final button = texts.members[isYes ? 1 : 2];
				FlxFlicker.flicker(button, 1, 0.1, false, true, function(flk:FlxFlicker) {
					new FlxTimer().start(0.5, function (tmr:FlxTimer) {
						FlxTween.tween(texts, {alpha: 0}, 0.2, {
							onComplete: (_) -> MusicBeatState.switchState(new TitleState())
						});
					});
				});
			} else {
				FlxG.sound.play(Paths.sound('cancelMenu'));
				FlxTween.tween(texts, {alpha: 0}, 1, {
					onComplete: (_) -> MusicBeatState.switchState(new TitleState())
				});
			}
		}
		super.update(elapsed);
	}

	function updateItems() {
		// it's clunky but it works.
		texts.members[1].alpha = isYes ? 1.0 : 0.6;
		texts.members[2].alpha = isYes ? 0.6 : 1.0;
	}
}
