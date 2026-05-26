if (!global.plot.fl1_gridbox_puzzle_solved && room == Room66) ||
(room == Rm_fl1_janitor_key && !global.plot.fl1_gridbox_puzzle_janitor_key_solved) {
//control setup
var left_key = keyboard_check_pressed(vk_left);
var right_key = keyboard_check_pressed(vk_right);
var up_key = keyboard_check_pressed(vk_up);
var down_key = keyboard_check_pressed(vk_down);

var accept_key = keyboard_check_pressed(ord("X"));

if (place_meeting(x, y, Obj_mainch_2)){
	if accept_key && !solved {
		global.doing_puzzle = !global.doing_puzzle;
	}
	//if accept_key && global.doing_puzzle {global.doing_puzzle = false};
	if (!solved) && global.doing_puzzle {
	
		var max_dist = room_width;
		if (instance_exists(Obj_gridbox_puzzle_unit)){
		
		for (var i = 0; i < instance_number(Obj_gridbox_puzzle_unit); i ++){
			var unit = instance_find(Obj_gridbox_puzzle_unit, i);
			if unit.my_manager == name{
			var cell_size = 30;
				with (unit){
				
					//------------movement------------//
					var blocker = Obj_gridbox_puzzle_blocker;
					if (right_key){
						if !(place_meeting(x + cell_size, y, [Obj_wall, Obj_wallGrab, Obj_gridbox_puzzle_unit, blocker])){
							x += cell_size;
						}
					}
					if (left_key){
						if !(place_meeting(x - cell_size, y, [Obj_wall, Obj_wallGrab, Obj_gridbox_puzzle_unit, blocker])){
							x -= cell_size;
						}
					}
					if (up_key){
						if !(place_meeting(x, y - cell_size, [Obj_wall, Obj_wallGrab, Obj_gridbox_puzzle_unit, blocker])){
							y -= cell_size;
						}
					}
					if (down_key){
						if !(place_meeting(x, y + cell_size, [Obj_wall, Obj_wallGrab, Obj_gridbox_puzzle_unit, blocker])){
							y += cell_size;
						}
					}
					//play sound
					if (down_key || up_key || right_key || left_key){
						var snd = audio_play_sound(Snd_snap1, 100, false);
						audio_sound_pitch(snd, 0.5);
					}
				
				
					}
				}
			}
		}
	}
} else {global.doing_puzzle = false};


//solve the puzzle for room 66
for (var i = 0; i < instance_number(Obj_gridbox_puzzle_button); i ++){
		var button = instance_find(Obj_gridbox_puzzle_button, i);
		if button.name == my_solve_button_name{
			if (button.solved){
				solved = true;
				if room == Room66 {
					global.plot.fl1_gridbox_puzzle_solved = true;
				}
				if (global.doing_puzzle){global.doing_puzzle = false};
			}
		}
	}
}

//solve the puzzle for the janitor key room by the key
if (room == Rm_fl1_janitor_key && instance_exists(Obj_janitor_door_key)){
	if Obj_janitor_door_key.path_clear {
		solved = true;
		global.doing_puzzle = false;
	}
}