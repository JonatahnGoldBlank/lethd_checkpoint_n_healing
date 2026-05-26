hp = 1;
immune = false;


state_id = "";
if (is_struct(global.puzzles)){
	if (variable_struct_exists(global.puzzles, state_id)){
		
	//	if (global.puzzles[state_id] == true){
		//	show_debug_message("set!");
			instance_destroy();
	//	}
	}
}
image_speed = 0;
behave = function() {
	Scr_enemy_damaged();
	if hp <= 0 {
		if (is_struct(global.puzzles)){
		//	show_debug_message("sgsdgsg");
			if (variable_struct_exists(global.puzzles, state_id)){
		//		show_debug_message("set");
				global.puzzles[state_id] = true;
			}
		}
			audio_play_sound(Snd_break_block, 1, false);
			instance_destroy();
		
	}
}



//show_debug_message(is_array(global.puzzles));