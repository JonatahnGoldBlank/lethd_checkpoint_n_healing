if instance_exists(Obj_mainch_2){
	if place_meeting(x, y, Obj_mainch_2){
		//if !found_start {
		//	start_x = Obj_mainch_2.x;
		//	start_y = Obj_mainch_2.y;
		//	found_start = true;
			max_dist = point_distance(point_x, point_y, start_x, start_y);
		//} 
		
		if by_x {point_y = Obj_mainch_2.y};
		if by_y {point_x = Obj_mainch_2.x};
		
		var dist = point_distance(point_x, point_y, Obj_mainch_2.x, Obj_mainch_2.y);
		vol = (dist/max_dist);
		vol = clamp(vol, 0, 1);
		
		show_debug_message(vol);
		
		if instance_exists(Obj_music_controller){
			if Obj_music_controller.current_music != noone {
				audio_sound_gain(Obj_music_controller.current_music, vol, 0);
			}
		}
	} //else {found_start = false};
}