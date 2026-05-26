
if instance_exists(Obj_mainch_2) 
{
	if global.mainch_hp <= 0 {
	if room != Rm_game_over {
	room_goto(Rm_game_over);
	}
	}
	instance_destroy();
}

