if place_meeting(x, y - 1, Obj_mainch_2) {
	
	if !met{ //apply first screenshake
		Scr_screen_shake(60, 2, 1);
		met = true;
	}
	
	//apply second screen shake
	scnd_shake_timer --;
	if scnd_shake_time < 0 {
		Scr_screen_shake(60, 2, 1);
	}
	
	//wait to crumble
	wait_time --;
	if wait_time <= 0 {
		instance_destroy();
	}
}