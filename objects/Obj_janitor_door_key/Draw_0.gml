if !falling { //touching the ground
	shader_set(Shd_flash);
	var col = c_green;
	draw_sprite_ext(sprite_index, image_index, x, y, shader_size, shader_size, image_angle, col, shader_alpha);
	shader_reset();
}

draw_self();



