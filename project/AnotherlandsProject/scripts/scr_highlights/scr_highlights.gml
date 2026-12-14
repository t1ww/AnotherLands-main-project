// User-Generated Script.gml - description
// code here >
function shader_set_outline(_sprite, _frame, _thickness = 1.5, _color = c_white) {
    var _tex = sprite_get_texture(_sprite, _frame);

    shader_set(shd_outline);

    shader_set_uniform_f(
        shader_get_uniform(shd_outline, "texture_Pixel"),
        texture_get_texel_width(_tex),
        texture_get_texel_height(_tex)
    );

    shader_set_uniform_f(
        shader_get_uniform(shd_outline, "thickness_power"),
        _thickness
    );

    shader_set_uniform_f(
        shader_get_uniform(shd_outline, "RGBA"),
        color_get_red(_color) / 255,
        color_get_green(_color) / 255,
        color_get_blue(_color) / 255,
        1
    );
}
