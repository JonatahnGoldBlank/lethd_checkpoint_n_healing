vspd = vspd * decrease_amount;

if vspd > .3 {
	y -= vspd;
} else {
	if fallspd < max_velocity {
		fallspd = fallspd * increase_amount;
	}
	y += fallspd;
}

x += hspd * side;

Scr_detroy_when_out_of_view();

if place_meeting(x, y, Obj_mainch_2){
	Scr_mainch_hp_deal(my_damage);
}

