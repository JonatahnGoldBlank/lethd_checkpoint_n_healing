draw_self();

if (flash){
	shader_set(Shd_flash);
	var flash_col = c_white;
	draw_sprite_ext(sprite_index, 0, x, y, 1, 1, image_angle, flash_col, alpha);
	shader_reset();
}