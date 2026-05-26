getControls();
backtrack_time --;

if (
		backtrack_time == mark_arr[mark_index] && backtrack_time > mark_arr[6]
		|| backtrack_time <= 0
	){
	//destroy old textbox in order to create a new one
	if instance_exists(Obj_textbox){instance_destroy(Obj_textbox)};
	if (text_index < array_length(text_array)-1){
		text_index ++;
		mark_index ++;
	}
}

//make text dissapear if went through all the texts
if (backtrack_time == array_length(mark_arr) - 1){
//	show_debug_message("!!!");
}

text_id = text_array[text_index];
if able_to_show_text && !instance_exists(Obj_textbox){
	create_textbox(text_id);
}


//-------------deactivate player----------------//
if (instance_exists(Obj_mainch_2)){
	with (Obj_mainch_2){
		//hide the player
		x = -100;
		y = -100;
		state_index = player_state.state_empty;
	}
}


//-------------draw sprite-----------------//
if (text_index <= 2) {frame_index = 0};
if (text_index > 2 && text_index <= 3) {frame_index = 1};
if (text_index > 3 && text_index < 5) {frame_index = 2};




//-----------teleport player to room-----------//
//if intro is over, or player decided to skip
if (backtrack_time == mark_end_seq || acceptKey){
	//don't allow any more textboxes to show up if scene is over
	able_to_show_text = false;
	//fade sound out
	audio_sound_gain(snd_backtrack, 0, 0.8*1000);
	if !(instance_exists(Obj_warp)){
		var _inst = instance_create_depth(0, 0, -99999999, Obj_warp);
	//	show_debug_message("created");
		_inst.target_x = target_x;
		_inst.target_y = target_y;
		_inst.target_room = target_room;
	}
	
}

//show_debug_message(instance_number(Obj_textbox));