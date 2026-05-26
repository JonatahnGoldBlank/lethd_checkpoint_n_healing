state_index();

var damage = 15;

if (place_meeting(x, y, Obj_mainch_2)){
	if (can_hurt){
		Scr_mainch_hp_deal(damage);
	}
}

//if (!can_hurt){visible = false} else {visible = true};