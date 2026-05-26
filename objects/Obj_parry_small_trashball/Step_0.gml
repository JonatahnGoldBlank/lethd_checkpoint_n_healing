y += yspd;

var spin_spd = 5;
image_angle += spin_spd;

//-------snap parry back--------//
if place_meeting(x, y, Obj_player_att_parent) && !met{
	met = true;
	yspd = -yspd;
}

if !place_meeting(x, y, Obj_player_att_parent){
	met = false;
}
//--------deal damage ------------//
var _d = 15;
if place_meeting(x, y, Obj_mainch_2){
	Scr_mainch_hp_deal(_d);
	instance_destroy();
}

//-------------destroy-----------//
Scr_detroy_when_out_of_view();
/*
if place_meeting(x, y - yspd, Obj_wall) {
	instance_destroy();
}
