if (file_exists("SaveFile1")){
	option[0, 0] = continuegame;	
} else {option[0, 0] = startgame};

var downKey = keyboard_check_pressed(vk_down);
var upKey = keyboard_check_pressed(vk_up);

var acceptKey = keyboard_check_pressed(ord("X"));

op_length = array_length(option[menu_level]);

if (pos >= op_length){pos = 0};
if (pos < 0) {pos = op_length - 1};

if !instance_exists(Obj_warp){
	if (downKey){
		pos ++;
		audio_play_sound(Snd_snap1, 1, false);
	}
	if (upKey){
		pos --;
		audio_play_sound(Snd_snap1, 1, false);
	}
	pos = clamp(pos, 0, op_length - 1);

	if (acceptKey) {
		switch(menu_level){
		
			case 0:
			switch(pos){
		
				//start game
				case 0:
			
				audio_play_sound(Snd_startbutton, 1, false);
				if !(instance_exists(Obj_warp)){
					var _inst = instance_create_depth(0, 0, -99999999, Obj_warp);
					
					//go to the room the player was last in based on the existing save file
					if !file_exists("SaveFile1"){
						_inst.target_x = target_x;
						_inst.target_y = target_y;
						_inst.target_room = target_room;
					} else {
						_inst.target_x = global.plot.checkpoint_spawn_x;
						_inst.target_y = global.plot.checkpoint_spawn_y;
						_inst.target_room = global.plot.checkpoint_spawn_room;
					}
					
				}
			
				break;
		
				//go to settings
				case 1:
				menu_level = 1;
				pos = 0;
				break;
		
				//quit
				case 2:
				game_end();
				break;
			}
			break;
	
			case 1:
			switch(pos){
			
				//controls
				case 0:
				menu_level = 2;
				pos = 0;
				break;
				
				//Reset Game
				case 1:
				Scr_game_reset();
				
				break;
			
				//go back
				case 2:
				menu_level = 0;
				pos = 0;
				break;
			}
			break;
			
			case 2:
			switch(pos){
				case 0:
					menu_level = 1;
					pos = 0;
				break;
			}
			break;
		}
	}
}
if (instance_exists(Obj_mainch_2)){
	with (Obj_mainch_2){
		//hide the player
		x = -100;
		y = -100;
		state_index = player_state.state_empty;
	}
}