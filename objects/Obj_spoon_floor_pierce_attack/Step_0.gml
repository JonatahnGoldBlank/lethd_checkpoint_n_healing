if (can_hurt) && place_meeting(x, y, Obj_mainch_2){
	Scr_mainch_hp_deal(15);
}

//event_inherited();
state_index();

if (state_index == floor_warn){
	if (warn_timer <= 3){
			warn_opacity -= 0.05;
	}
}

