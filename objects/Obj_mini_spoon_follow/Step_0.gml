var alpha_amt = 0.03;
if (image_alpha < 1 + alpha_amt){
	image_alpha += alpha_amt;
}

Scr_destroy_when_out_of_room();

if instance_exists(Obj_mainch_2){
	var dir_x = Obj_mainch_2.x;
	var dir_y = Obj_mainch_2.y;
	var dir = round(point_direction(x, y, dir_x, dir_y));
	var dir_diff = angle_difference(dir, image_angle);
	
	if spinning {
		can_hurt = false;
		var angle_spd = 2;
		
		image_angle += angle_spd*sign(dir_diff);

		if abs(dir_diff) < angle_spd {
			spinning = false;
			target_dir = point_direction(x, y, dir_x, dir_y);
			image_angle = target_dir;
			audio_play_sound(Snd_mainchDive, 1, false, 0.5);
		}
	} else {
		if wait_time > -1 {wait_time --};
		if wait_time <= 0 {
			can_hurt = true;
			var spd = 8;
			x += lengthdir_x(spd, target_dir);
			y += lengthdir_y(spd, target_dir);
		}
	}
	
	var d = 15;
	if place_meeting(x, y, Obj_mainch_2) && can_hurt {
		Scr_mainch_hp_deal(d);
	}
}