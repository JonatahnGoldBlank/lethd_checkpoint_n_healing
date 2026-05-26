if (displayed_coins < global.coins){
	coins_alpha += 0.05;
	coins_display_timer = coins_display_time;
	displayed_coins += coins_tick_spd;
	if !audio_is_playing(Snd_coincollect1){
		audio_play_sound(Snd_coincollect1, 100, false);
	}
}
if (displayed_coins >= global.coins) && (global.coins != 0){
	if (coins_display_timer >= 0){
		coins_alpha = 1;
		coins_display_timer --;
	}
	if (coins_display_timer <= 0){
		if (coins_alpha >= 0){
			coins_alpha -= 0.05;
		}
	}
}

if (global.camera_freeze){
	camera_freeze_timer --;
}
if (camera_freeze_timer <= 0){
	camera_freeze_timer = camera_freeze_time;
	global.camera_freeze = false;
}

//resize screen
if (keyboard_check_pressed(vk_enter)){
	window_set_fullscreen(!window_get_fullscreen());
}