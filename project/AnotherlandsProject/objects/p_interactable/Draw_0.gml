/// @description Insert description here
// You can write your code in this 
if (focused) {
	// drawing the button hint
	draw_set_alpha(.5);
	draw_set_color(c_black);
	draw_rectangle(x-6, bbox_top - 16, x+6, bbox_top - 4, false);
	draw_set_default();
	draw_text(x, bbox_top-10, key_interact);
	
	// Drawing outline
	set_shd_outline(sprite_index, image_index, 1.5, c_white);
	draw_self();
	shader_reset();
}

// Draw self
draw_self();
