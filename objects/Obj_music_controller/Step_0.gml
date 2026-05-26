if room == Room50 || room == Room83 || room = Room81 {
	current_music = Snd_icefloor_bg;
}
if (room == Rm_meet_icy){current_music = noone};

if (room == Rm_parlor_view){current_music = Snd_enterview};
if (room == Rm_icecream_entrance){current_music = noone};

if (current_music != noone){
	if !(audio_is_playing(current_music)){
		audio_play_sound(current_music, 0.1, true);
	}
}
if (room == Rm_game_over){
	audio_stop_sound(current_music);
}