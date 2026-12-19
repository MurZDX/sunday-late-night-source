package objects;

class ButtonSprite extends FlxSprite
{
    public var selectFunction:Void->Void;

    public static var tweenTime:Float = 1.5;

	public function new(x:Float, y:Float, path:String, SelectFunction:Void->Void)
	{
        super(x,y);
        this.selectFunction = SelectFunction;
        loadGraphic(Paths.image(path));
	}

    public function Select()
    {
        FlxTween.tween(this, {y: this.y + 320, alpha: 0}, tweenTime, {ease: FlxEase.quadOut, onComplete: (_) -> {
            if (selectFunction != null)
            {
                selectFunction();
            }
        }});
    }
}
