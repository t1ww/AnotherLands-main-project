/// @description > obj_playerCharacter Create event
// > import here
// Components
import(cmp_playerInput);
import(cmp_playerCharacterStats)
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
__ = {};
with __ {
	/// Checking on ground
	prev_y = other.y;
		
	// Player stats
	base_speed  = 3;
	walk_speed  = .5;
	air_control = .05;
	
	// Movement stats
	h_accel   = .25; // This means take 4 frames for full speed
	grv		  = .35;
	fall_fric = .05; // Falling slower
	jump_spd  = 5.5;
	
	/// Dashing
	can_dash   = true;
	base_dash_speed = 12;
}

// Public
// Account
name = "player";

// Dynamic stats
h_speed = 0;
v_speed = 0;
facing_direction = RIGHT; // RIGHT = 1, LEFT = -1;

// Movements
movement = function() {
	// INPUT CHECK
	var _h_input = cmp_playerInput.get_h();
	var _v_input = cmp_playerInput.get_v();
	var _sprint_input = cmp_playerInput.get_sprint();
	// HORIZONTAL CONTROLS
    if (_h_input != 0) {
        // increasing speed
        if (_sprint_input.check) {
            // running
            h_speed = (_h_input) * __.base_speed;
        }else{
            // walking
            h_speed = (_h_input) * __.base_speed * __.walk_speed;
        }
    } else { 
		// Stopping
		h_speed = 0;
    }
	
	// VERTICAL CONTROLS
	if (_v_input.pressed && jump_count < array_length(jump_array)) {
		jump();
	}
	// Gravity
	var _gravity = __.grv;
	v_speed = v_speed + ((v_speed > 0)? __.grv - __.fall_fric : __.grv );
	
	// Move and collide
	var _colliders = movement_collision(h_speed,v_speed,obj_collision);
	// Set h_speed to 0 when hitting wall
	if(array_length(_colliders.h_colliders) != 0){
	    h_speed = 0;
	}
	// Set v_speed to 0 when hitting ground
	if(array_length(_colliders.v_colliders) != 0){
	    v_speed = 0;
	}
	if (!on_ground() and state != state.mid_air) {
		state.set_state(state.mid_air);	
	}
	var _moving = (h_speed != 0 or !on_ground() );
	return _moving;
}

movement_collision = function(_hsp, _vsp, _collsion_object) {
	// apply speed with collision
	// Horizontal move & collide
	var _h_colliders = move_and_collide(_hsp, 0, _collsion_object, abs(_hsp));
         
	// Vertical move & collide
	var _v_colliders = move_and_collide(0, _vsp, _collsion_object, abs(_vsp) , _hsp, _vsp, _hsp, _vsp);

	return { h_colliders : _h_colliders, v_colliders : _v_colliders };
}

on_ground = function() {
	if (y != __.prev_y or !place_meeting(x,bbox_bottom,obj_collision)) {
		__.prev_y = y;
		return false;
	} else {
		return true;	
	}
}

/// Jumping
// Handle jumps
jump = function() {
	jump_array[jump_count]();
	jump_count++;	
}

// For creating new jumps
normal_jump = function() {
	v_speed = -__.jump_spd;
}

jump_ext = function(_hsp,_vsp,_extra_function = function() {}) {
	h_speed += _hsp;
	v_speed =  _vsp;
	_extra_function();
}

// Jump variables
jump_count = 0;
jump_array = [normal_jump,normal_jump];

/// Handles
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
