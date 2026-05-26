




if place_meeting(x, y - 1, Obj_mainch_2) {
	met = true;
}


if met && !place_meeting(x, y - 1, Obj_mainch_2) {
	away = true;
}

if met && away {
	falling = true;
	instance_destroy();
}
//show_debug_message(id);