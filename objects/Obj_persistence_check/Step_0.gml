
if (global.flags.state_id == true){
	show_debug_message("entered");
}

if place_meeting(x, y, Obj_mainch_2){
	global.flags.state_id = true;
}

if global.flags.state_id == true {
	instance_destroy();
}