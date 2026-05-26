draw_self();
var camx = camera_get_view_x(view_camera[0]);
var camy = camera_get_view_y(view_camera[0]);

if flash_alpha > 0 {
	shader_set(Shd_flash);
	//same paremeters as usual ones
	draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, 
	flash_color, flash_alpha);
	shader_reset();
}