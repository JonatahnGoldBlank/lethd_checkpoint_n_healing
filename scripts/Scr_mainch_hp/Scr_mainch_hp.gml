///@desc Scr_mainch_hp_heal(_heal_amount)
///@param _heal_amount
function Scr_mainch_hp_heal(_heal_amount){
	if global.mainch_hp < global.mainch_max_hp
	{
		
		if (global.mainch_hp + _heal_amount) < global.mainch_max_hp
		{
			global.mainch_hp = global.mainch_hp + _heal_amount;
		} else {global.mainch_hp = global.mainch_max_hp};
	}
}

///@desc function Scr_mainch_hp_deal(_damage_amount)
///@ param _damage_amount
function Scr_mainch_hp_deal(_damage_amount){
	if instance_exists(Obj_mainch_2)
	{
	//	show_debug_message(global.invisibility_time);
		if (global.invisibility_time == global.invisibility_frames){
	//		show_debug_message("now dealing damage");
			global.mainch_hp -= _damage_amount;
			Obj_mainch_2.taking_damage = true;
		}
	}
}




function Scr_inv_frames(){
	
	inv_time = 1; //1 second
	inv_timer = game_get_speed(gamespeed_fps)*inv_time;
}