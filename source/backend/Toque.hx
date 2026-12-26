package backend;

import openfl.display.Sprite;
import openfl.display.GradientType;
import openfl.events.Event;
import openfl.events.KeyboardEvent;
import openfl.events.MouseEvent;
import openfl.events.TouchEvent;
import openfl.geom.Matrix;
import openfl.text.TextField;
import openfl.text.TextFormat;
import states.PlayState;
import states.TitleState;
import states.FlashingState;
import substates.PauseSubState;
import substates.GameOverSubstate;

typedef Zona = {id:String, x:Float, y:Float, w:Float, h:Float, cor:Int, ?txt:String, ?tecla:Int, ?nota:String, ?some:Bool}

/**
 * Controles de toque. Cada zona da tela aperta uma tecla de verdade, entao as musicas,
 * os menus e os scripts funcionam no celular do mesmo jeito que no teclado.
 */
class Toque extends Sprite
{
	public static var ligado(get, never):Bool;
	static function get_ligado():Bool
		return #if mobile true #else Sys.getEnv('SUBST_TOQUE') == '1' #end;

	static inline var L:Float = 1280;
	static inline var A:Float = 720;
	static final CORES:Array<Int> = [0xE23B3B, 0x3B8CFF, 0x3BD16F, 0xFFD23B];
	static final NOTAS:Array<String> = ['note_left', 'note_down', 'note_up', 'note_right'];

	/** o ultimo toque caiu num botao desenhado? (entao nao e clique na tela) */
	public static var pegou:Bool = false;
	var zonas:Array<Zona> = [];
	var dedos:Map<Int, Zona> = [];
	var modo:String = '';
	var artes:Map<String, Sprite> = [];

	public function new()
	{
		super();
		mouseEnabled = mouseChildren = false;
		addEventListener(Event.ADDED_TO_STAGE, function(_)
		{
			#if mobile
			stage.addEventListener(TouchEvent.TOUCH_BEGIN, function(e) desce(e.touchPointID, e.stageX, e.stageY), false, 10);
			stage.addEventListener(TouchEvent.TOUCH_MOVE, function(e) anda(e.touchPointID, e.stageX, e.stageY), false, 10);
			stage.addEventListener(TouchEvent.TOUCH_END, function(e) sobe(e.touchPointID), false, 10);
			#else
			stage.addEventListener(MouseEvent.MOUSE_DOWN, function(e) desce(0, e.stageX, e.stageY), false, 10);
			stage.addEventListener(MouseEvent.MOUSE_MOVE, function(e) anda(0, e.stageX, e.stageY), false, 10);
			stage.addEventListener(MouseEvent.MOUSE_UP, function(e) sobe(0), false, 10);
			#end
		});
		addEventListener(Event.ENTER_FRAME, function(_) quadro());
	}

	function qual():String
	{
		if(FlxG.state == null) return '';
		var sub = FlxG.state.subState;
		while(sub != null && sub.subState != null) sub = sub.subState;
		if(sub is CustomFadeTransition) return modo;
		if(sub is PauseSubState) return 'livre';
		if(sub is GameOverSubstate) return 'morte';
		if(FlxG.state is PlayState)
		{
			var p = PlayState.instance;
			if(p == null || PlayState.SONG == null) return '';
			var m:String = Paths.formatToSongPath(PlayState.SONG.song);
			if(m == 'server-lobby') return 'praca';
			if(p.inCutscene || p.endingSong || !(@:privateAccess p.startedCountdown)) return 'toca';
			return SEMANA.contains(m) ? 'jogoE' : 'jogo';
		}
		if(FlxG.state is TitleState) return 'toca';
		if(FlxG.state is states.Praca || FlxG.state is states.AvisoCelular || FlxG.state is FlashingState #if mobile || FlxG.state is states.Instala #end || FlxG.state is states.LoadingState) return '';
		return 'menu';
	}
	static final SEMANA:Array<String> = ['normal-match', 'reconnected', 'dont-leave', 'full-servers', 'voice-call', 'hold-on', 'delete'];

	function monta(m:String)
	{
		solta();
		modo = m;
		zonas = [];
		removeChildren();
		artes = [];
		switch(m)
		{
			case 'toca':
				zonas.push({id: 'tudo', x: 0, y: 0, w: L, h: A, cor: 0, tecla: 13, some: true});
			case 'praca':
				direcional();
				zonas.push({id: 'q', x: 8, y: 330, w: 84, h: 64, cor: 0x232527, txt: 'Q', tecla: 81});
				zonas.push({id: 'r', x: 1188, y: 330, w: 84, h: 64, cor: 0x232527, txt: 'E', tecla: 69});
			case 'morte':
				zonas.push({id: 'sai', x: 645, y: 400, w: 260, h: 120, cor: 0, tecla: 27, some: true});
				zonas.push({id: 'volta', x: 8, y: 52, w: 84, h: 64, cor: 0x232527, txt: '<', tecla: 27});
				zonas.push({id: 'tudo', x: 0, y: 0, w: L, h: A, cor: 0, tecla: 13, some: true});
			case 'jogo' | 'jogoE':
				zonas.push({id: 'pausa', x: 1198, y: 6, w: 76, h: 60, cor: 0x232527, txt: 'II', tecla: 27});
				var topo:Float = 0;
				var base:Float = A;
				if(m == 'jogoE')
				{
					base = A - 104;
					zonas.push({id: 'espaco', x: 0, y: base, w: L, h: 104, cor: 0xF2F2F4, txt: 'SPACE', tecla: 32});
				}
				for(i in 0...4) zonas.push({id: 'n$i', x: i * L / 4, y: topo, w: L / 4, h: base, cor: CORES[i], nota: NOTAS[i]});
			case 'menu':
				direcional();
			case 'livre':
				direcional();
				zonas.push({id: 'q', x: 8, y: 330, w: 84, h: 64, cor: 0x232527, txt: 'Q', tecla: 81});
				zonas.push({id: 'r', x: 1188, y: 330, w: 84, h: 64, cor: 0x232527, txt: 'E', tecla: 69});
		}
		for(z in zonas) if(!z.some) desenha(z);
	}

	/** cruz na esquerda, A e B na direita: serve pra todos os menus */
	function direcional()
	{
		zonas.push({id: 'e', x: 4, y: 512, w: 92, h: 92, cor: 0x232527, txt: '<', nota: 'ui_left'});
		zonas.push({id: 'd', x: 180, y: 512, w: 92, h: 92, cor: 0x232527, txt: '>', nota: 'ui_right'});
		zonas.push({id: 'c', x: 92, y: 424, w: 92, h: 92, cor: 0x232527, txt: '^', nota: 'ui_up'});
		zonas.push({id: 'b', x: 92, y: 600, w: 92, h: 92, cor: 0x232527, txt: 'v', nota: 'ui_down'});
		zonas.push({id: 'ok', x: 1156, y: 540, w: 116, h: 116, cor: 0x1E9A3C, txt: 'A', tecla: 13});
		zonas.push({id: 'volta', x: 1030, y: 590, w: 104, h: 104, cor: 0xC8301E, txt: 'B', tecla: 27});
	}

	function desenha(z:Zona)
	{
		var s:Sprite = new Sprite();
		var g = s.graphics;
		if(z.id.charAt(0) == 'n')
		{
			var mt:Matrix = new Matrix();
			mt.createGradientBox(z.w, 260, Math.PI / 2, 0, z.h - 260);
			g.beginGradientFill(GradientType.LINEAR, [z.cor, z.cor], [0, .55], [0, 255], mt);
			g.drawRect(2, z.h - 260, z.w - 4, 260);
			g.endFill();
			s.alpha = .3;
		}
		else
		{
			g.lineStyle(2, 0xFFFFFF, .5);
			g.beginFill(z.cor, .75);
			g.drawRoundRect(3, 3, z.w - 6, z.h - 6, 22, 22);
			g.endFill();
			var t:TextField = new TextField();
			t.defaultTextFormat = new TextFormat(openfl.utils.Assets.getFont('assets/fonts/vcr.ttf').fontName, z.id == 'espaco' ? 34 : 40, z.id == 'espaco' ? 0x232527 : 0xFFFFFF, null, null, null, null, null, CENTER);
			t.width = z.w;
			t.height = 52;
			t.y = (z.h - 46) / 2;
			t.text = z.txt;
			t.selectable = false;
			s.addChild(t);
			s.alpha = z.id == 'espaco' ? .3 : .5;
		}
		s.x = z.x;
		s.y = z.y;
		addChild(s);
		artes.set(z.id, s);
	}

	inline function px(x:Float):Float return x / stage.stageWidth * L;
	inline function py(y:Float):Float return y / stage.stageHeight * A;

	function acha(x:Float, y:Float):Zona
	{
		for(z in zonas) if(x >= z.x && x < z.x + z.w && y >= z.y && y < z.y + z.h) return z;
		return null;
	}

	function desce(id:Int, x:Float, y:Float)
	{
		var z = acha(px(x), py(y));
		#if TESTE_X86 trace('toque $id $x $y de ${stage.stageWidth}x${stage.stageHeight} modo $modo -> ${z == null ? null : z.id}'); #end
		pegou = z != null && !z.some;
		if(z == null) return;
		if(dedos.exists(id)) sobe(id);
		dedos.set(id, z);
		if(conta(z) == 1)
		{
			if(soltar.remove(z)) tecla(z, false);
			quando.set(z.id, nq);
			tecla(z, true);
		}
	}

	function anda(id:Int, x:Float, y:Float)
	{
		var a = dedos.get(id);
		if(a == null || a.id.charAt(0) != 'n') return;
		var z = acha(px(x), py(y));
		if(z == null || z == a || z.id.charAt(0) != 'n') return;
		sobe(id);
		desce(id, x, y);
	}

	function sobe(id:Int)
	{
		var z = dedos.get(id);
		if(z == null) return;
		dedos.remove(id);
		if(conta(z) == 0)
		{
			if(nq - (quando.exists(z.id) ? quando.get(z.id) : 0) < 3) soltar.push(z); // toque rapido demais: solta daqui a pouco
			else tecla(z, false);
		}
	}
	var nq:Int = 0;
	var quando:Map<String, Int> = [];
	var soltar:Array<Zona> = [];

	function conta(z:Zona):Int
	{
		var n:Int = 0;
		for(q in dedos) if(q == z) n++;
		return n;
	}

	function solta()
	{
		for(k in [for(k in dedos.keys()) k]) sobe(k);
		for(z in soltar) tecla(z, false);
		soltar = [];
	}

	/** o flixel confunde A, S e W com outras teclas se a letra nao vier junto */
	static inline function letra(k:Int):Int return k >= 65 && k <= 90 ? k + 32 : k == 13 || k == 27 || k == 32 ? k : 0;

	function tecla(z:Zona, baixo:Bool)
	{
		#if TESTE_X86 trace('tecla ${z.id} $baixo ${z.tecla} ${ClientPrefs.keyBinds.get(z.nota)}'); #end
		var k:Int = z.tecla != null ? z.tecla : cast ClientPrefs.keyBinds.get(z.nota)[0];
		var s = artes.get(z.id);
		if(s != null) s.alpha = baixo ? 1 : (z.id.charAt(0) == 'n' || z.id == 'espaco' ? .3 : .5);
		stage.dispatchEvent(new KeyboardEvent(baixo ? KeyboardEvent.KEY_DOWN : KeyboardEvent.KEY_UP, true, true, letra(k), k));
	}

	var voltaT:Int = 0;
	function quadro()
	{
		if(stage == null || FlxG.game == null) return;
		nq++;
		for(z in soltar.copy()) if(nq - quando.get(z.id) >= 3) { soltar.remove(z); if(conta(z) == 0) tecla(z, false); }
		scaleX = stage.stageWidth / L;
		scaleY = stage.stageHeight / A;
		var m:String = qual();
		if(m != modo) monta(m);
		#if android
		if(voltaT > 0 && --voltaT == 0) stage.dispatchEvent(new KeyboardEvent(KeyboardEvent.KEY_UP, true, true, 0, 27));
		if(FlxG.android.justPressed.BACK && voltaT == 0)
		{
			stage.dispatchEvent(new KeyboardEvent(KeyboardEvent.KEY_DOWN, true, true, 0, 27));
			voltaT = 4;
		}
		#end
	}
}
