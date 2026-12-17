/// @description > obj_playerCharacter Create event
// Inherit
event_inherited();

// > import here
// Components
import(cmp_playerInput);
import(cmp_playerCharStats)
import(cmp_eyesBlinking);
import(cmp_bodyParts);

// States
import(cmp_state_animation);
import(cmp_state_logic);

// Debug
import(cmp_debugPlayer);

// > code here
/// Variable initializations
// Private
with __ {
	// Dashing
	can_dash   = true;
	base_dash_speed = 12;
}

// Public
/// Jumping
// Handle jumps
jump = function() {
	jump_array[jump_count]();
	jump_count++;	
}

normal_jump = function() {
	v_speed = -__.jump_spd;
}

// Example special
/*
floaty_jump = function() {
	v_speed = -__.jump_spd;
	__.fall_fric = 0.7; <- Set this as a buff, with removes condition as "on landed"
}
*/

// Jump variables
jump_count = 0;
jump_array = [normal_jump,normal_jump];

// Dash
handle_dash = function() {
	var _dash = cmp_playerInput.get_dash();
	if (_dash and __.can_dash) {
		state.set_state(state.dash);
	}	
}

/// Setters
set_pos = function(_x,_y){
	x = _x;
	y = _y;
	return self;
}

set_sprite = function(_spr) {
	if(sprite_index != _spr) {
		sprite_index = _spr;	
	}
}

set_facing_direction = function(_dir) {
	facing_direction = (_dir == 0)? 1: _dir;
	image_xscale     = facing_direction;	
}

// Animations
animation_wrap = function(_start, _end) {
	if (image_index < _start or image_index > _end) {
		image_index = _start;
	}
}

/// ON CREATE
// Set player 1 unit closer to the screen
depth -= 1;

// Bodyparts
cmp_bodyParts.init_on_instance(self);

// States
cmp_state_animation.init_on_instance(self);
cmp_state_logic.init_on_instance(self);

/// CAMERA
cont_camera.set_target(self)
	.set_look_ahead(true);

// Debug
cmp_debugPlayer.watches();
cmp_debugPlayer.parts_color_picker();
show_debug_overlay(false);
