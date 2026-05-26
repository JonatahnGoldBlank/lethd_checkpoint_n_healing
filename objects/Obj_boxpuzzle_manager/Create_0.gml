my_caller = noone;

unit_num = 3;
door_to_open = "";

created_units = false;

x_offset = 0;
y_offset = 2;

unit_w = 27;
unit_h = 27;

obj_unit = Obj_boxpuzzle_unit;
units = [];

colors = [
	c_white,
	c_red,
	c_orange,
	c_yellow,
	c_maroon,
	c_green,
	c_purple,
	c_fuchsia
];

flavor_num = 6;

stand_on = 0;
col_val = 0;

answer_key = [
	1,
	2,
	3
];

solved = false;

state_id = "box puzzle fl1";

//destroy if already solved
if (is_struct(global.puzzles)){
	if (variable_struct_exists(global.puzzles, state_id)){
		if (global.puzzles[state_id] == true){
			instance_destroy();
		}
	}
}

