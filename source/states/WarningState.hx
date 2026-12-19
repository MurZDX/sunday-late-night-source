package states;

class WarningState extends MusicBeatState
{
	var mainText:FlxText;
	var warningRed:FlxText;
	var globalFont:String = "vcr.ttf";
    var leaving:Bool = false;

	override function create()
	{
		super.create();

		warningRed = new FlxText(0, 0, 0, "Warning", 16);
		warningRed.setFormat(Paths.font(globalFont), 32, FlxColor.RED);
		warningRed.updateHitbox();
		warningRed.screenCenter(X);
		add(warningRed);

		mainText = new FlxText(0, 0, 0, "
This mod contains sensitive themes related to suicide, depression, flashing lights, and screen shaking.\nWe thank Shippy for giving us permission to post the mod.
WE DO NOT SUPPORT THE ACTIONS OF MAYMAYZ4DAYS.\nAFTER ALL, THIS MOD WAS MADE FOR FUN AND ALSO TO TELL THE STORY AND LORE OF THE CHARACTER.
With all that said, press Enter to continue.", 16);

        mainText.setFormat(Paths.font(globalFont), 18, FlxColor.WHITE, CENTER);
        mainText.updateHitbox();
        mainText.screenCenter();
        add(mainText);
	}

    override function update(elapsed:Float)
    {
        super.update(elapsed);

        if (controls.ACCEPT || controls.BACK)
        {
            if (!leaving)
            {
                FlxG.sound.play(Paths.sound("confirmMenu"));
                leaving = true;
                new FlxTimer().start(1.2,(_) -> {
                    FlxTween.tween(mainText, {alpha: 0}, 1, {onComplete: (_) ->
                    {
                        MusicBeatState.switchState(new TitleState());
                    }});

                    FlxTween.tween(warningRed, {alpha: 0}, 1);
                });
            }
        }
    }
}
