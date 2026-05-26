draw_self();


if place_meeting(x, y, Obj_enemy_parent) {
	var my_enemy = instance_place(x, y, Obj_enemy_parent);
	if flash_alpha > 0 {
	shader_set(Shd_flash);
	//same paremeters as usual ones
	with (my_enemy){
		draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, 
		c_white, Obj_player_att_parent.flash_alpha);
		}
		shader_reset();
	}
}