//find caller
if (my_caller == noone){
	//loop through all possible callers on screen
	for (var i = 0; i < instance_number(Obj_boxpuzzle_fl1); i ++){
		var inst = instance_find(Obj_boxpuzzle_fl1, i);
		
		if (inst.name == door_to_open){
			my_caller = inst;
			break;
		}
	}
}

//create units	
if (my_caller != noone) && !created_units{
	created_units = true;
	for (var i = 0; i < unit_num; i ++){
		var unit = instance_create_depth(
			my_caller.x + x_offset,
			my_caller.y + y_offset +  i * (y_offset + unit_h),
			my_caller.depth-1,
			obj_unit
		);
		units[i] = unit;
		//tell the units what door they're part of
		unit.my_manager = other;
	}
}

//control setup
var left_key = keyboard_check_pressed(vk_left);
var right_key = keyboard_check_pressed(vk_right);
var up_key = keyboard_check_pressed(vk_up);
var down_key = keyboard_check_pressed(vk_down);

var accept_key = keyboard_check_pressed(ord("X"));

if (place_meeting(x, y, Obj_mainch_2)){
	if accept_key && !solved {
		global.doing_puzzle = !global.doing_puzzle;
		//show_debug_message(string(global.doing_puzzle));
		};
	//if accept_key && global.doing_puzzle {global.doing_puzzle = false};
	if (!solved) && global.doing_puzzle {
	//global.doing_puzzle = true;
	//control
	if (down_key) {stand_on ++
		if (stand_on >= unit_num){
			col_val = units[0].image_index;
		} else {
			col_val = units[stand_on].image_index;
		}
	}
	if (up_key) {stand_on --;
		if (stand_on < 0){
			col_val = units[unit_num -1].image_index;
		} else {
			col_val = units[stand_on].image_index;
		}
	}

	if (right_key) {col_val ++};
	if (left_key) {col_val --};

	//keep in range
	if (stand_on >= unit_num) {stand_on = 0};
	if (stand_on < 0) {stand_on = unit_num - 1};

	if (col_val >= flavor_num) {col_val = 0};
	if (col_val < 0) {col_val = flavor_num - 1};


	//set color
	units[stand_on].image_index = col_val;
	//check answer
	if (units[0].image_index == answer_key[0]) &&
		(units[1].image_index == answer_key[1]) &&
		(units[2].image_index == answer_key[2]){
			solved = true;
		}
	}
} else {global.doing_puzzle = false};

if (solved){
	global.doing_puzzle = false;
	if (is_struct(global.puzzles)){
		if (variable_struct_exists(global.puzzles, state_id)){
			global.puzzles.state_id = true;
		}
	}
	audio_play_sound(Snd_break_block, 1, false);
	with (my_caller) {solved = true};
	//instance_destroy(my_caller);
	instance_destroy();
}
