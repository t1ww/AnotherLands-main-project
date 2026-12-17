/// @description > obj_character Create event
// > import here
// > code here
/// Private
__ = {};
with __ {
	// Checking on ground
	prev_y = other.y;
	
	// Movement stats
	// Land
	base_speed  = 3;
	walk_speed  = .5;
	h_accel   = .25; // This means take 4 frames for full speed
	
	// Air
	grv		  = .35;
	air_control = .05; // Stronger h_speed movement mid air
	air_fric = .1 // How much air is against the current h_speed
	fall_fric = 0; // How much air is against the current v_speed
	jump_spd  = 5.5; // Jump strength
}

/// Public
// Identity
name = "character";

// Physical properties
h_speed = 0;
v_speed = 0;

// Direction
facing_direction = RIGHT; // RIGHT = 1, LEFT = -1;

// Functions
on_ground = function() {
    return place_meeting(x, y + 1, obj_collision);
}

