//handle time
if scene_timer < scene_length {
	scene_timer ++
}

//apply screen shake
if will_shake {
Scr_screen_shake(-scene_length , (scene_timer/120) + 1, 1);
}

//cover screen
white_cover_alpha = (scene_timer/scene_length);

//play sound 
var snd_r_cymb = Snd_ut_reversecymbal;
var snd_length = 60*(audio_sound_length(snd_r_cymb));

if !audio_played {
	if (scene_timer > (scene_length - snd_length)){
		audio_play_sound(snd_r_cymb, 1, false);
		audio_played = true;
	}
}

//switch room when cutscene ends
if (scene_timer >= scene_length){
	will_shake = false;
	room_goto(Rm_crash_start);
	instance_destroy();
}

