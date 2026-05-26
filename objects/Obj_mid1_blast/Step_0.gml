image_xscale = sign(dir);

x += spd * dir;

if (place_meeting(x - spd*dir, y - 1, Obj_wall)) || 
	(!place_meeting(x, y + 1, [Obj_wall, Obj_semiSolidPlat])) {
	instance_destroy();
}

if (place_meeting(x, y, Obj_mainch_2)){
	Scr_mainch_hp_deal(damage);
//	instance_destroy();
}