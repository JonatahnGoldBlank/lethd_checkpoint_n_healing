var vf_amt = 35;

if instance_exists(Obj_player_att_parent){
	if (place_meeting(x, y, Obj_mainch_2)) && !dropping {
		face = sign(Obj_mainch_2.x - x);
		if (face == 0) {face = 1};
		dropping = true;
		global.vanilla_force_current += vf_amt;
	}
}

var spin_spd = 3;
var fall_spd = 4;

if dropping {
	image_angle += (face*spin_spd);
	vspd += grav;
	y += vspd;
	x += (face*hspd);
}

Scr_destroy_when_out_of_room()