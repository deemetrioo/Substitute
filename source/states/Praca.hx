package states;

import backend.Song;
import backend.Highscore;
import backend.WeekData;
import flixel.FlxState;
import flixel.addons.transition.FlxTransitionableState;

/** A praca e o menu do jogo. Todo lugar que voltava pros menus do Psych Engine volta pra ca. */
class Praca extends MusicBeatState
{
	/** troca os menus do Psych pela praca; sair da propria praca volta pra tela de titulo */
	public static function troca(s:FlxState):FlxState
	{
		if(s is StoryMenuState || s is FreeplayState || s is MainMenuState || s is ModsMenuState)
		{
			var naPraca:Bool = FlxG.state is PlayState && PlayState.SONG != null && Paths.formatToSongPath(PlayState.SONG.song) == 'server-lobby';
			s.destroy();
			return naPraca ? new TitleState() : new Praca();
		}
		return s;
	}

	override function create()
	{
		super.create();
		persistentUpdate = false;
		if(FlxG.sound.music != null) FlxG.sound.music.stop();
		PlayState.isStoryMode = false;
		PlayState.storyPlaylist = [];
		PlayState.chartingMode = false;
		PlayState.changedDifficulty = false;
		PlayState.deathCounter = 0;
		PlayState.seenCutscene = false;
		if(WeekData.weeksList == null || WeekData.weeksList.length < 1) WeekData.reloadWeekFiles(true);
		Difficulty.resetList();
		Song.loadFromJson('server-lobby', 'server-lobby');
		PlayState.storyDifficulty = 1;
		FlxTransitionableState.skipNextTransIn = true;
		FlxTransitionableState.skipNextTransOut = true;
		LoadingState.loadAndSwitchState(new PlayState(), true);
	}
}
