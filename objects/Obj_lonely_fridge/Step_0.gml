getControls();
if place_meeting(x, y, Obj_mainch_2) {
	if !revealed {
		if keyboard_check_pressed(ord("X")){
			angle_spd[0] = 5;
			angle_spd[1] = 4.9;
			revealed = true;
		}
	}
}

angle[0] += angle_spd[0];
angle_spd[0] *= slower[0];

angle[1] -= angle_spd[1];
angle_spd[1] *= slower[1];

if (abs(angle_spd[0]) < 0.1) {
	angle_spd[0] = 0;
}

if (abs(angle_spd[1]) < 0.1) {
	angle_spd[1] = 0;
}