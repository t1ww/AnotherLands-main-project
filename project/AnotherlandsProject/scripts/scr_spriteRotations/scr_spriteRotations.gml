// scripts/draw_self_pixel_rot.gml
/// @function draw_self_pixel_rot(_offset)
/// @description Drop-in replacement for draw_self() with pixel-perfect rotation and optional shader padding.
function draw_self_pixel_rot(_offset = 2) {
    if (image_angle == 0) {
        draw_self();
        exit;
    }

    // 1. Calculate required surface size from tight bounding box
    var _ox = sprite_get_xoffset(sprite_index);
    var _oy = sprite_get_yoffset(sprite_index);

    var _left   = sprite_get_bbox_left(sprite_index);
    var _right  = sprite_get_bbox_right(sprite_index) + 1;
    var _top    = sprite_get_bbox_top(sprite_index);
    var _bottom = sprite_get_bbox_bottom(sprite_index) + 1;

    var _max_x = max(abs(_ox - _left), abs(_right - _ox));
    var _max_y = max(abs(_oy - _top), abs(_bottom - _oy));

    var _req_size = ceil(point_distance(0, 0, _max_x, _max_y) * 2) + 4;
    _req_size += _offset * 2;

    // 2. Manage one shared static surface for all instances
    static _shared_surf = -1;
    static _curr_size = 0;

    if (!surface_exists(_shared_surf) || _req_size > _curr_size) {
        if (surface_exists(_shared_surf)) {
            surface_free(_shared_surf);
        }

        _curr_size = max(_curr_size, _req_size);
        _shared_surf = surface_create(_curr_size, _curr_size);
    }

    // 3. Draw rotated sprite onto the shared 1x1 pixel grid
    surface_set_target(_shared_surf);
    draw_clear_alpha(c_black, 0);

    var _half = _req_size div 2;

    draw_sprite_ext(
        sprite_index,
        image_index,
        _half,
        _half,
        sign(image_xscale),
        sign(image_yscale),
        image_angle,
        image_blend,
        image_alpha
    );

    surface_reset_target();

    // 4. Draw the used portion of the shared surface
    var _scale_x = abs(image_xscale);
    var _scale_y = abs(image_yscale);

    draw_surface_part_ext(
        _shared_surf,
        0, 0, _req_size, _req_size,
        x - (_half * _scale_x),
        y - (_half * _scale_y),
        _scale_x,
        _scale_y,
        c_white,
        1
    );

    draw_self();

    shader_reset();
}