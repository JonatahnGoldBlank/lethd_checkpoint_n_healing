/// @param sound
function Scr_bg_music(sound){
	
	if instance_exists(Obj_music_controller) {
	var c_mu = Obj_music_controller.current_music;
	
	if c_mu != sound || sound == noone {
		if (audio_is_playing(c_mu)){
			audio_stop_sound(c_mu);
		}
	c_mu = sound;
	if (sound != c_mu){
		audio_play_sound(sound, 1, true);
	}
	
	}
}

}