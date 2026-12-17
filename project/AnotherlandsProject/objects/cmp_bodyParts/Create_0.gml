/// @description > objectname eventname event
// > import here
// > code here

// Inherit the parent event
event_inherited();

on_init = function() {
	// Body parts
	bodyparts_array = [];
	draw_separate_self = true;

	// Body parts Colors
	character_color = {
		skin  : c_white,
		eyes  : c_red,
		hair  : c_white,
		hat   : c_white,
		shirt : c_white,
		pants : c_white,
	}

	// Constructor
	bodypart = function(_sprite, _follow, _offset_x, _offset_y, _target_color, _new_color, _config = function() {}) constructor {
	    // variables
	    sprite_index = _sprite;
	    follow = _follow;
	    offset_x = _offset_x;
	    offset_y = _offset_y;
	    visible = true;
	    // color
	    target_color = _target_color;
	    new_color_part_name = _new_color;

	    draw = function() {
	        if (visible) {
	            var _x, _y;
	            _x = follow.x + offset_x;
	            _y = follow.y + offset_y;
			
	            var _color_array = [
	                [c_white, follow.character_color.skin], // Apply color.skin to c_white
	                [target_color, variable_instance_get(follow.character_color, new_color_part_name)] // Apply new color to target color
	            ];
	            shader_set_replace_colors(_color_array);
			
	            draw_sprite_ext(sprite_index, follow.image_index, _x, _y, follow.image_xscale, follow.image_yscale, 0, c_white, 1);
	            shader_reset(); // Reset the shader after drawing
	        }
	    }

	    array_push(follow.bodyparts_array, self);
	}

	// Create the body parts for drawing
	legs		= new bodypart(spr_player_legs,		 self, 0, 0, make_color_rgb(0, 0, 255), "pants");
	body		= new bodypart(spr_player_body,		 self, 0, 0, make_color_rgb(255, 0, 0), "shirt");
	back_arm	= new bodypart(spr_player_back_arm,  self, 0, 0, make_color_rgb(255, 0, 0), "shirt");
	front_arm	= new bodypart(spr_player_front_arm, self, 0, 0, make_color_rgb(255, 0, 0), "shirt");
	head		= new bodypart(spr_player_head,		 self, 0, 0, make_color_rgb(255, 0, 0), "hat");
	eyes		= new bodypart(spr_player_eyes,		 self, 0, 0, make_color_rgb(20, 0, 0 ), "eyes");
	hair		= new bodypart(spr_player_hair,		 self, 0, 0, make_color_rgb(0, 255, 0), "hair");

	// Function for draw
	char_draw_self = function() {
	    array_foreach(bodyparts_array, function(_e, _i) {
	        _e.draw();
	    });
	}	
}
