with my_plat {
	if place_meeting(x, y - 1, Obj_mainch_2) {
		met = true;
	}

	if met && !place_meeting(x, y - 1, Obj_mainch_2) { //but we also need to check for the other block in the plat
		away = true;
	}

	if met && away {
		falling = true;
	}
}

if instance_exists(my_plat){
	if my_plat.falling {
		if place_meeting(x, y + 1, Obj_mainch_2){
			falling = true;
		} else falling = true;
	}
}

if falling {
	//find closest instance
	var near = Obj_plat_conecapsule;
	if place_meeting(x + 1, y, near) || place_meeting(x - 1, y, near){
		//show_debug_message("csf");
		if (!near.falling) {
			near.falling = true;
		}
	//near.fall_timer --;
	}

	if (fall_spd <= max_velocity){
		fall_spd = fall_spd * increase_amount;
	}
	
	//make it fall
	fall_timer --;
	if fall_timer <= 0 {
		y += fall_spd;
		fall_timer = 0;
		
		//make it rotate
		image_angle += (rot_side * rot_spd);
	}
	
	
}


Scr_destroy_when_out_of_room();