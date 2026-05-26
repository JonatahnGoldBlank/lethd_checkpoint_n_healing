controlsSetUp();
getControls();


if place_meeting(x, y, Obj_mainch_2) 
&& upkey
&& !instance_exists(Obj_warp)
{
	var _inst = instance_create_depth(0, 0, -99999999, Obj_warp);
	_inst.target_x = target_x;
	_inst.target_y = target_y;
	_inst.target_room = target_room;
	
	//instance_create_depth(Obj_mainch.x, Obj_mainch.y, 0, Obj_mainch_prison);
}

if instance_exists(Obj_warp)
{
	//show_debug_message("warping");
}