var _damage = 12;
image_xscale = sign(attack_side);
image_alpha -= fade_spd;

if (place_meeting(x, y, Obj_wall)){
	instance_destroy();
}


if image_alpha >= 0.2 {
	if place_meeting(x, y, Obj_mainch_2){
//		if (global.invisibility_time == global.invisibility_frames)
//		{
			Scr_mainch_hp_deal(_damage);
		//	instance_destroy();
			image_alpha -= fade_spd * 10;
			
//		}
	}
}

if image_alpha <= 0 {instance_destroy()};


// get player x position
x += move_spd * sign(attack_side);

