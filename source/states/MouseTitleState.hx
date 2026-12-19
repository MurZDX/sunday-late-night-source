package states;

import flixel.addons.display.FlxBackdrop;

class MouseTitleState extends MusicBeatState
{
    var bg:FlxBackdrop;

	override function create()
	{
		super.create();
         
        bg = new FlxBackdrop(Paths.image("titleState/bg"), XY);
        add(bg);
        bg.scale.set(0.65,0.65);
        bg.updateHitbox();
        bg.screenCenter();
        bg.velocity.set(100,0);
	}
}
