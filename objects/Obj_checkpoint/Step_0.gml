getControls();
if (place_meeting(x, y, Obj_mainch_2)){
	if (keyboard_check_pressed(ord("X"))){
		
		
		//-----save game-----//
		global.mainch_hp = global.mainch_max_hp;
		global.spawn_x = x;
		global.spawn_y = y;
		global.spawn_room = room;
		
		global.plot.checkpoint_spawn_x = global.spawn_x;
		global.plot.checkpoint_spawn_y = global.spawn_y;
		global.plot.checkpoint_spawn_room = global.spawn_room;
		
		Scr_game_save();
		
		//play sound
		var snd_save = Snd_gamesaved;
		if !(audio_is_playing(snd_save)){
			audio_play_sound(snd_save, 1, false);
			image_blend = c_white;
		}
	}
}