#pragma header

#define round(a) floor(a + 0.5)
#define texture flixel_texture2D
#define iResolution openfl_TextureSize
uniform float iTime;
#define iChannel0 bitmap
uniform sampler2D iChannel1;
uniform sampler2D iChannel2;
uniform sampler2D iChannel3;

vec3 getBlurred(sampler2D tex, vec2 uv, float intensity) {
    vec3 col = vec3(0.0);
    vec2 off = vec2(intensity) / iResolution.xy;
    
    col += texture(tex, uv + vec2(-off.x, -off.y)).rgb;
    col += texture(tex, uv + vec2( 0.0,   -off.y)).rgb;
    col += texture(tex, uv + vec2( off.x, -off.y)).rgb;
    col += texture(tex, uv + vec2(-off.x,   0.0)).rgb;
    col += texture(tex, uv).rgb;
    col += texture(tex, uv + vec2( off.x,   0.0)).rgb;
    col += texture(tex, uv + vec2(-off.x,   off.y)).rgb;
    col += texture(tex, uv + vec2( 0.0,    off.y)).rgb;
    col += texture(tex, uv + vec2( off.x,    off.y)).rgb;
    
    return col / 9.0;
}

vec2 crtCurve(vec2 uv) {
    uv = uv * 2.0 - 1.0;
    vec2 offset = uv.yx / 3.5;
    uv = uv + uv * offset * offset;
    uv = uv * 0.5 + 0.5;
    return uv;
}

void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;

    float aspect = iResolution.x / iResolution.y;
    float targetAspect = 4.0 / 3.0;
    
    vec2 centeredUv = uv - 0.5;
    if (aspect > targetAspect) {
        centeredUv.x *= aspect / targetAspect;
    } else {
        centeredUv.y *= targetAspect / aspect;
    }
    uv = centeredUv + 0.5;

    vec2 curvedUv = crtCurve(uv);

    vec3 sharpCol = texture(iChannel0, curvedUv).rgb;
    vec3 blurredCol = getBlurred(iChannel0, curvedUv, 6.0); 
    
    float dist = distance(curvedUv, vec2(0.5));
    float edgeMask = smoothstep(0.3, 0.6, dist);
    
    vec3 col = mix(sharpCol, blurredCol, edgeMask * 0.15); 

    float borderMask = step(0.0, curvedUv.x) * step(0.0, curvedUv.y) * (1.0 - step(1.0, curvedUv.x)) * (1.0 - step(1.0, curvedUv.y));
    col *= borderMask;

    col *= 0.5 + 0.5 * 16.0 * curvedUv.x * curvedUv.y * (1.0 - curvedUv.x) * (1.0 - curvedUv.y);
    col *= vec3(0.95, 1.05, 0.95);
    col *= 0.9 + 0.1 * sin(10.0 * iTime + curvedUv.y * 700.0);
    col *= 0.99 + 0.01 * sin(110.0 * iTime);

    float noise = fract(sin(dot(curvedUv.xy + vec2(iTime), vec2(12.9898, 78.233))) * 43758.5453123);
    col -= noise * 0.10;

    fragColor = vec4(col, texture(iChannel0, curvedUv).a * borderMask);
}

void main() {
    mainImage(gl_FragColor, openfl_TextureCoordv * openfl_TextureSize);
}