state_id = "me";



global.flags.state_id = false;

if (variable_struct_exists(global.flags, state_id)){
	instance_destroy();
}



/*if (is_struct(global.puzzles)){
	if (variable_struct_exists(global.puzzles, state_id)){
		show_debug_message("inside");	
	}
}

global.puzzles[state_id] = false;
*/
