h = 150;
rest_image = 3;
throw_image = 8;

state_rest = function() {
	image_index = rest_image;
	image_speed = 0;
	if instance_exists(Obj_mainch_2){
		if ((Obj_mainch_2.x > bbox_left) && (Obj_mainch_2.x < bbox_right)) { //xbounds
			if (Obj_mainch_2.y > y) && (Obj_mainch_2.y < (y + h)) {
				//show_debug_message("wgfwvgswg");
				state_index = state_attack;
			}
		}
	}
}

state_attack = function () {
	//show_debug_message("shshsh");
	image_speed = 1;
	if image_index > (image_number - 1){
		state_index = state_rest;
	}
	
	//create trashball
	if image_index == throw_image {
		var snd_throw = Snd_handthrow;
		audio_play_sound(snd_throw, 1, false);
		audio_sound_pitch(snd_throw, random_range(0.5, 1.5));
		instance_create_depth(x + 19, y + 17, depth + 1, Obj_parry_small_trashball);
	}
}

state_index = state_rest;