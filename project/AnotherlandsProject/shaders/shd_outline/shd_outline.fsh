// Fragment shader
varying vec2 v_vTexcoord;
varying vec4 v_vColour;

uniform vec2 texture_Pixel;
uniform float thickness_power;
uniform vec4 RGBA;

void main()
{
    vec2 thickness = texture_Pixel * thickness_power;

    // Only render outside the original sprite.
    float original_alpha = texture2D(gm_BaseTexture, v_vTexcoord).a;

    if (original_alpha > 0.0) {
        gl_FragColor = vec4(0.0);
        return;
    }

    float alpha = 0.0;

    alpha = max(alpha, texture2D(gm_BaseTexture, v_vTexcoord + vec2(-thickness.x, 0.0)).a);
    alpha = max(alpha, texture2D(gm_BaseTexture, v_vTexcoord + vec2( thickness.x, 0.0)).a);
    alpha = max(alpha, texture2D(gm_BaseTexture, v_vTexcoord + vec2(0.0, -thickness.y)).a);
    alpha = max(alpha, texture2D(gm_BaseTexture, v_vTexcoord + vec2(0.0,  thickness.y)).a);

    gl_FragColor = RGBA * v_vColour * alpha;
}
