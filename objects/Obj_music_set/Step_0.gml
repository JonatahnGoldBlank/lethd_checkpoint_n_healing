if place_meeting(x, y, Obj_mainch_2){
	if instance_exists(Obj_music_controller){
		if Obj_music_controller.current_music != noone {
			audio_sound_gain(Obj_music_controller.current_music, target_vol, 0);
		}
	}
}