if global.mainch_hp <= 0
{
	global.interactive = false;
	instance_create_depth(x, y, 0, Obj_send_game_over);
}

//------------------plot-----------------//

if room == Rm_meet_icy
{
	global.met_icy = true;
}

