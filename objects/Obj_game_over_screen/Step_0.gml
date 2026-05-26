//change colors smoothly
//get base color
color_time += 0.002;
if (((color_time + 4)*0.5 + 0.5) > 360*4) {color_time = 0};
var r = (sin(color_time)*0.5 + 0.5) * 255;
var g = (sin(color_time + 2)*0.5 + 0.5) * 255;
var b = (sin(color_time + 4)*0.5 + 0.5) * 255;

col = make_color_rgb(r, g, b);
//show_debug_message([r, g, b]);
//get complementary color
var col_hue = color_get_hue(col);
var col_sat = color_get_saturation(col);
var col_val = color_get_value(col);

//rotate hue by 180 degrees
col_hue = (col_hue + 128) mod 256;

comp_col = make_color_hsv(col_hue, col_sat, col_val);

//timer to get the black bg away
if (bg_new_timer <= bg_new_time){
	bg_new_timer ++;
}
if (bg_new_timer >= bg_new_time){
	if (fade_in_alpha <= 1){
		fade_in_alpha += 0.005;
	}
}

//move the backgrounds
bg_1_x += bg_1_spd;
bg_2_x += bg_2_spd;

//---------------menu stuff
var _upKey = keyboard_check_pressed(vk_up);
var _downKey = keyboard_check_pressed(vk_down);
var _acceptKey = keyboard_check_pressed(ord("X"));

if (_upKey) {op_index --};
if (_downKey) {op_index ++};
if (op_index < 0) {op_index = array_length(option) - 1};
if (op_index > array_length(option) - 1) {op_index = 0};

if (_acceptKey){
	switch(op_index){
		case 0: //continue
			//continue the game
			if !(instance_exists(Obj_warp)) {
					var _inst = instance_create_depth(0, 0, -99999999, Obj_warp);
					if audio_is_playing(snd_gameover){audio_stop_sound(snd_gameover)};
					
					global.mainch_hp = global.mainch_max_hp;
					with Obj_mainch_2 {
						state_index = player_state.state_dead;
						global.invisibility_time = global.invisibility_frames;
					}
					
					//go to the room the player was last in based on the existing save file
					if !file_exists("SaveFile1"){
						_inst.target_x = target_x;
						_inst.target_y = target_y;
						_inst.target_room = target_room;
					} else {
						_inst.target_x = global.plot.checkpoint_spawn_x;
						_inst.target_y = global.plot.checkpoint_spawn_y;
						_inst.target_room = global.plot.checkpoint_spawn_room;
						//room_goto(global.plot.checkpoint_spawn_room);
						//show_debug_message([_inst.target_x, _inst.target_y, _inst.target_room]);
					}
					with Obj_mainch_2 {
						state_index = player_state.state_idle;
					}
					
				}
		break;
	
		case 1: //quit
			//quit the game
			game_end();
		break;
	}
}