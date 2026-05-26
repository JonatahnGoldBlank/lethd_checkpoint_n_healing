image_angle ++;


if place_meeting(x, y, Obj_mainch ) {
	
	if !audio_is_playing(Snd_watersip) {
		audio_play_sound(Snd_watersip, 1, false);
	}

	image_xscale -= micro_amount;
	image_yscale -= micro_amount;
} else {audio_stop_sound(Snd_watersip)};




if image_xscale <= 0.1 || image_yscale <= 0.1 {
	audio_stop_sound(Snd_watersip);
	instance_destroy();
}