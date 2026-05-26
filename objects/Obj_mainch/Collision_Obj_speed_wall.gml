if abs(xspd) > 4 {
	if (place_meeting(x + xspd, y, Obj_speed_wall) || place_meeting(x - xspd, y, Obj_speed_wall)) {
		with (Obj_speed_wall) {
			instance_destroy(self);
		}
	}
}