if place_meeting(x, y, Obj_player_att_parent){
	hehe = true;
}

if hehe {
	flashAlpha = 0.7;
}

if flashAlpha > 0 {
	flashAlpha -= 0.05;
}


if hehe && instance_exists(Obj_player_att_parent){
	hehe = false;
}


if place_meeting(x, y, Obj_player_att_parent) && !immune{
		myhp -= global.damage;
		immune = true;
	} else if !place_meeting(x, y, Obj_player_att_parent) {immune = false};

if myhp <= 0 {
	cone_alive = false; //make the cone invisible after hurting it enough times
}