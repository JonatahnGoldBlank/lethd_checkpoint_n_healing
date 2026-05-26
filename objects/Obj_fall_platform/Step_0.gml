if place_meeting(x, y - 1, Obj_mainch) {
	met = true;
}


if met && !place_meeting(x, y - 1, Obj_mainch) {
	away = true;
}

if met && away {
	image_speed = 1;
	if image_index >= image_number - 1 {
		instance_destroy();
	}
}

