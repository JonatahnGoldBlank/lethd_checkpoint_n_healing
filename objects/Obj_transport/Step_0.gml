getControls();

if place_meeting(x, y, Obj_mainch_2) && upkey && !instance_exists(Obj_warp_transport)
{
	var _inst = instance_create_depth(0, 0, -99999999, Obj_warp_transport);
	//show_debug_message("created");
	_inst.target_x = target_x;
	_inst.target_y = target_y;
	_inst.start_x = Obj_mainch_2.x;
	_inst.start_y = Obj_mainch_2.y;
	//_inst.target_room = target_room;
	
	Obj_camera.state_index = Obj_camera.state_transport;
	
	//instance_create_depth(Obj_mainch.x, Obj_mainch.y, 0, Obj_mainch_prison);
	//global.interactive = false;
}