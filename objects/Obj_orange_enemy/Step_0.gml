event_inherited();

state_index();
/*
if state_index != (state_defeat_fall || state_defeat)  {
	if place_meeting(x - xspd, y, Obj_wall){
		face = -face;
	}
}
*/
image_xscale = lerp(image_xscale, face*1, 0.1);
image_yscale = lerp(image_yscale, 1, 0.1);


//lose health points
if place_meeting(x, y, Obj_player_att_parent) && !immune{
		myhp -= global.damage;
//		show_debug_message("here");
		image_xscale = random_range(face*0.9, face*1.1);
		image_yscale = random_range(0.9, 1.1);
		immune = true;
		
	} //else if !place_meeting(x, y, Obj_player_att_parent) {immune = false};

if state_index != state_defeat || state_index != state_defeat_fall {
	if place_meeting(x, y, Obj_mainch_2) && can_hurt {
		Scr_mainch_hp_deal(damage_amount);
	}
}

//show_debug_message(hurt_timer);
