// redundant
if puzzle1_switch == true
{
	if place_meeting(x, y, Obj_mainch) && keyboard_check_pressed(ord("X"))
	{
		image_index += 1;
		Obj_puzzle_stain.image_index = 0;
	}
}
//

if (place_meeting(x, y, Obj_mainch_2) && keyboard_check_pressed(ord("X"))){
	if !switched{
		var ping_snd = audio_play_sound(Snd_snap1, 100, false);
	//	audio_sound_pitch(ping_snd, 0.3);
		switched = true;
		image_index = 1;
	}
}