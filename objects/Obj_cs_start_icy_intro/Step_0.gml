if (global.plot.icy_intro == false){

	if (place_meeting(x, y, Obj_mainch_2)){
		Obj_mainch_2.sprite_index = Spr_rosette_idle;
	}


	if place_meeting(x, y, Obj_mainch_2){
		//change camera's state to not follow the player
		if (instance_exists(Obj_camera)){
			if (Obj_camera.state_index == Obj_camera.state_free)
			{Obj_camera_slide_follower.x = Obj_mainch_2.x};
		
			Obj_camera.state_index = Obj_camera.state_following_slide;
			if !(initiated){
			Obj_camera_slide_follower.x -= 1;
			} 
			if (Obj_camera_slide_follower.x <= 780)
				initiated = true;
		}
	}


	if (initiated){
		
		if instance_exists(Obj_textbox){
			var _p = Obj_textbox.page;
			//threat player with pointy cones and slow music down
		if (_p == 18) {
			if !(created_threat_cones){
				//audio_sound_pitch(cs_mus, 0.9);
				audio_sound_gain(cs_mus, 0, 500);
				var cone_num = 3;
				var threat_cone_w = sprite_get_height(Spr_icy_cone_threat);
				var threat_cone_x = Obj_mainch_2.x - ((threat_cone_w*cone_num) - threat_cone_w)/2;
				var threat_cone_y = 210;
					for (var i = 0; i < cone_num*threat_cone_w; i += threat_cone_w){
						instance_create_depth(threat_cone_x + i, threat_cone_y, depth - 1, Obj_icy_intro_cone_threat);
					}
					created_threat_cones = true;
				}
			}
			
		if (_p >= 19){
			audio_sound_gain(cs_mus, 1, 500);
			if (instance_exists(Obj_icy_intro_cone_threat)){
				instance_destroy(Obj_icy_intro_cone_threat);
			}
		}
		
		}
		
		if (shake_count < shake_num){
			shake_timer --;
			if (shake_timer <= 0){
				Scr_screen_shake(1*60, 2, 1);
				audio_play_sound(Snd_mainchHit, 1, false);
				shake_count ++;
				shake_timer = shake_time;
			}
		}
		if (shake_count == shake_num){ //icy breaks
			if (!broke_in){
				//---create icy---//
				icy_object = instance_create_depth(icy_spawn_x, icy_spawn_y, depth, Obj_icy_npc);
				//---play sounds---//
				//break sound
				audio_play_sound(Snd_break_block, 1, false);
				//theme
				cs_mus = audio_play_sound(Snd_icy_theme, 1, true);
				//----create text box-----//
				create_textbox("icy intro whooza");
				broke_in = true;
			}
		}
		//make icy shake
		if (instance_exists(icy_object)){
			var wave_offset = 12;
			icy_object.x = Scr_wave(icy_spawn_x - wave_offset, icy_spawn_x + wave_offset, 4, 0);
			if (broke_in && !(instance_exists(Obj_textbox))){
				audio_stop_sound(Snd_icy_theme);
			}
		}
		//make icy go away when the cutscene is over
		if !(instance_exists(Obj_textbox)){
			var icy_run_spd = 25;
			if (instance_exists(icy_object)){
				icy_object.y -= icy_run_spd;
				if (icy_object.y <= - sprite_get_width(icy_object.sprite_index)){
					icy_ran = true;
					//instance_destroy(icy_object);
				}
			}
			if (icy_ran){
					Obj_camera_slide_follower.x += 1;
					if (Obj_camera_slide_follower.x >= Obj_mainch_2.x){
					if (instance_exists(Obj_camera)){
						Obj_camera.state_index = Obj_camera.state_free;
						cutscene_over = true;
					
					}
				}
		}
	}

		//end cutscene if icy ran away
		if (cutscene_over){
			global.plot.icy_intro = true;
			if (instance_exists(Obj_camera_slide_follower))
			{instance_destroy(Obj_camera_slide_follower)};
			instance_destroy(icy_object);
			instance_destroy();
		}
	}
}