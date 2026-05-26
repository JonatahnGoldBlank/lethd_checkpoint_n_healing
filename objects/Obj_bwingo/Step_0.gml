bwingo_state();

//show_debug_message(global.mainch_hp);

if place_meeting(x, y, Obj_player_att_parent){
	bwingo_state = state_hurt;
}

if place_meeting(x, y, Obj_mainch_2){
	Scr_mainch_hp_deal(1);
}