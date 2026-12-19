package shaders;

import flixel.system.FlxAssets.FlxShader;

class FodaseShader extends FlxShader
{
	@:glFragmentSource('
// Automatically converted with https://github.com/TheLeerName/ShadertoyToFlixel

#pragma header

#define iResolution vec3(openfl_TextureSize, 0.)
uniform float iTime;
#define iChannel0 bitmap
uniform sampler2D iChannel1;
#define texture flixel_texture2D

// end of ShadertoyToFlixel header

void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
	vec2 uv = fragCoord.xy / iResolution.xy;

	vec2 uvDist = vec2(uv.xy);
	// iChannelResolution[1] was always (0,0,0) here, so this had no effect anyway.
	// If you want time-based panning of the distortion sample, use an explicit offset instead:
	// uvDist.x += 0.05 * sin(iTime / 5.0);
	// uvDist.y += 0.05 * cos(iTime / 5.0);

	vec4 distortionColor = texture(iChannel1, uvDist);

	uv.x = uv.x + distortionColor.x / 20.0;
	uv.y = uv.y + distortionColor.y / 20.0;

	vec4 col = texture(iChannel0, uv);

	fragColor = col;
}

void main() {
	mainImage(gl_FragColor, openfl_TextureCoordv*openfl_TextureSize);
}')
	public function new()
	{
		super();
	}

	public function setITime(V:Float)
	{
		this.iTime.value = [V];
	}
}
