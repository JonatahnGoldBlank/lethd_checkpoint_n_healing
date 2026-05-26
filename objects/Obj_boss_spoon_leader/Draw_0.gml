if (state_index != state_defeat){
	draw_self();
}

if state_index == state_floorattack{
	if !floor_att_over {
		shader_set(Shd_flash);
		draw_sprite_ext(sprite_index, image_index, x, y, sign(face), 1, 0, c_black, 0.5);
		shader_reset();
	}
}

if (state_index == state_defeat){
	//draw death scene
	draw_sprite(sprite_index, image_index, x + defeat_half_r_x, y - 180 + defeat_half_r_y);
	draw_sprite(Spr_spoon_leader_defeat_l, image_index, x + defeat_half_l_x, y - 80 + defeat_half_l_y);
	if !(crown_stopped){
		draw_sprite_ext(Spr_spoon_leader_crown, image_index, x + crown_x, y - 190 + crown_y, 1, 1, crown_angle, c_white, 1);
	} else {
		//just draw the crown again but stop its animation
		draw_sprite_ext(Spr_spoon_leader_crown, 0, x + crown_x, y - 190 + crown_y, 1, 1, crown_angle, c_white, 1);
	}
}

/*
if state_index == state_idle{
draw_text(0, 0, "idle");
} else
if state_index == state_bow{
draw_text(0, 0, "bow");
} else
if state_index == state_blush{
draw_text(0, 0, "blush");
} else
if state_index == state_jump{
draw_text(0, 0, "jump");
} else
if state_index == state_floorattack{
draw_text(0, 0, "floor");
} 