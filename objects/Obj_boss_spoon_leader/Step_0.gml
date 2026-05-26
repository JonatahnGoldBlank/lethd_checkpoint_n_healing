getControls();
state_index();

if (global.plot.spoon_leader == BOSS_EMPTY){
	image_xscale = face;

	if !(instance_exists(Obj_player_att_parent)){
		immune = false;
	}

	if my_life <= 0 {
		if (state_index != state_defeat){
			audio_play_sound(Snd_break_block, 1, false);
			instance_create_depth(x, y, depth, Obj_freeze_frame);
		}
		state_index = state_defeat;
	}
}




/*
if (place_meeting(x, y, Obj_player_att_parent)){
	shader_set(Shd_flash);
	if flashAlpha > 0 {
		shader_set(Shd_flash);
		//same paremeters as usual ones
		draw_sprite_ext(sprite_index, image_index, x, y, image_xscale*face, image_yscale, image_angle, 
		c_white, flash_alpha);
	}
	shader_reset();
}