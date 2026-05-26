//destroy existing textbox
if instance_exists(Obj_textbox){
	instance_destroy(Obj_textbox);
}
//stop playing sound
if audio_is_playing(snd_backtrack){
	audio_stop_sound(snd_backtrack);
}