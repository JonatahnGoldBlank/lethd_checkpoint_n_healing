draw_self();

if cone_alive {
	draw_sprite(sprite_index, 1, x, y);

	if flashAlpha > 0 {
		shader_set(Shd_flash);
	
		draw_sprite_ext(sprite_index,
		1, 
		x, 
		y, 
		image_xscale, 
		image_yscale, 
		image_angle, 
		flashColor, 
		flashAlpha);
	
		shader_reset();
	}
}