//fullscreen toggle
if keyboard_check_pressed(vk_f4)
{
	window_set_fullscreen(!window_get_fullscreen());
}

if (state_index == state_transport) && instance_exists(Obj_warp_transport){
	
}


//exit if there's no player in the room
//if !instance_exists(Obj_mainch) exit;
//if !instance_exists(Obj_mainch) {show_debug_message("!!")}

state_index();


if room == Rm_elevator1
{
	if instance_exists(Obj_big_elevator_plat)
	{
	state_index = state_room_elevator1;}
	if global.collision_number_spamton == !2
	{
	// _camY = Obj_mainch.y - _camHeight/2;
		global.room_big_elevator_change_room_height = true;
		
	}
	if global.room_big_elevator_change_room_height
	{state_index = state_free}
} 

//------------------------------------changing the big_elevator_room_height to do an epic spamton prank----------------------------//
	
	
if global.slide_room_camera
{
	state_index = state_following_slide;
}

//state_free();