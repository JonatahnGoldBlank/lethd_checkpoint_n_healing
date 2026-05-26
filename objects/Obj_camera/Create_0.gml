


finalCamX = 0;
finalCamY = 0;

camTrailSpd = 0.25;

_camX = 0;
_camY = 0;

state_free = function()
	{
		
	//get camera size
	var _camWidth = camera_get_view_width(view_camera[0]);
	var _camHeight = camera_get_view_height(view_camera[0]);

	//get camera target coordinates
//	if !(global.camera_freeze){
	_camX = Obj_mainch_2.x - _camWidth/2; //how much of the view is subtracted
	_camY = Obj_mainch_2.y - _camHeight/2;
//	}
//	} else {
//	if (global.camera_freeze){
		//show_debug_message("freezing");
		_camX = lerp(_camX, Obj_mainch_2.x - _camWidth/2, 0.15);
		_camY = lerp(_camY, Obj_mainch_2.y - _camHeight/2, 0.15);
//	};
//	}
	//constrain the camera to room borders
	_camX = clamp(_camX, 0, room_width-_camWidth);
	_camY = clamp(_camY, 0, room_height-_camHeight);

	//------------------------------------changing the big_elevator_room_height to do an epic spamton prank----------------------------//
	if global.room_big_elevator_change_room_height
	{
		_camY = clamp(_camY, 0, 2820 -_camHeight);
	}
	
	


	//set camera coordinates variables
	finalCamX += (_camX - finalCamX) * camTrailSpd;
	finalCamY += (_camY - finalCamY) * camTrailSpd;

	//set camera coordinates
	camera_set_view_pos(view_camera[0], finalCamX, finalCamY);
	
	//check for stealth collision
	if instance_exists(Obj_mainch_2){
		with Obj_mainch_2 {
			if (place_meeting(x, y, Obj_stealth_zoom)){
				with Obj_camera {
					state_index = state_stealth_zoom;
				}
			}
		}
	}
}



zoom_w = 0;
zoom_y = 0;
w = 720;
h = 540;

state_stealth_zoom = function(){
	stealth_zoom_amount = 0.7;
	if (instance_exists(Obj_mainch_2)){
		
		with (Obj_mainch_2){
			if !(place_meeting(x, y, Obj_stealth_zoom)){
				with (Obj_camera){
					state_index = state_free;
					stealth_zoom_amount = 1;
				} 
			}
		}
		
	//get camera size
	zoom_w = w*stealth_zoom_amount;
	zoom_h = h*stealth_zoom_amount;

	//get camera target coordinates
	_camX = Obj_mainch_2.x - zoom_w/2; //how much of the view is subtracted
	_camY = Obj_mainch_2.y - zoom_h/2;

		//show_debug_message("freezing");
//		_camX = lerp(_camX, Obj_mainch_2.x - w/2, 0.15);
//		_camY = lerp(_camY, Obj_mainch_2.y - h/2, 0.15);

	//constrain the camera to room borders
	_camX = clamp(_camX, 0, room_width- zoom_w);
	_camY = clamp(_camY, 0, room_height- zoom_h);

	//set camera coordinates variables
	finalCamX += (_camX - finalCamX) * camTrailSpd;
	finalCamY += (_camY - finalCamY) * camTrailSpd;

	//set camera coordinates
	camera_set_view_pos(view_camera[0], finalCamX, finalCamY);
	
	camera_set_view_size(view_camera[0], zoom_w, zoom_h);
	
	}
}

state_room_elevator1 = function()
{
	//get camera size
	var _camWidth = camera_get_view_width(view_camera[0]);
	var _camHeight = camera_get_view_height(view_camera[0]);

	//get camera target coordinates
	var _camX = Obj_mainch.x - _camWidth/2; //how much of the view is subtracted
	var _camY = Obj_big_elevator_plat.y - 30 - _camHeight;

	//constrain the camera to room borders
	_camX = clamp(_camX, 0, room_width-_camWidth);
	_camY = clamp(_camY, 0, 2820 -_camHeight);
	
	//set camera coordinates variables
	finalCamX += (_camX - finalCamX) * camTrailSpd;
	finalCamY += (_camY - finalCamY) * camTrailSpd;

	//set camera coordinates
	camera_set_view_pos(view_camera[0], finalCamX, finalCamY);
	state_free();
} 

state_following_slide = function()
{
	//if room == Rm_slide
	//{
	//get camera size
	var _camWidth = camera_get_view_width(view_camera[0]);
	var _camHeight = camera_get_view_height(view_camera[0]);

	//get camera target coordinates
	var _camX = Obj_camera_slide_follower.x - _camWidth/2; //how much of the view is subtracted
	var _camY = Obj_camera_slide_follower.y - _camHeight/2;

	//constrain the camera to room borders
	_camX = clamp(_camX, 0, room_width-_camWidth);
	_camY = clamp(_camY, 0, room_height-_camHeight);

	//set camera coordinates variables
	//finalCamX += (_camX - finalCamX) * camTrailSpd;
	//finalCamY += (_camY - finalCamY) * camTrailSpd;

	//set camera coordinates
	camera_set_view_pos(view_camera[0], _camX, _camY);
//	}
}

transport_x = 0;
transport_y = 0;

has_transport_start = false;

state_transport = function()
{
	if instance_exists(Obj_warp_transport){
		if !has_transport_start {
			transport_x = Obj_mainch_2.x;
			transport_y = Obj_mainch_2.y;
			has_transport_start = true;
		}
		
		if (round(transport_x) == Obj_warp_transport.target_x) && (round(transport_y) == Obj_warp_transport.target_y)
		{
			//get player to new position
			Obj_mainch_2.x = Obj_warp_transport.target_x;
			Obj_mainch_2.y = Obj_warp_transport.target_y;
			instance_destroy(Obj_warp_transport);
			//show_debug_message("transported");
			state_index = state_free;
			
			has_transport_start = false;
		}
		
		//change camera position
		if instance_exists(Obj_warp_transport){
		transport_x = lerp(transport_x, Obj_warp_transport.target_x, 0.1);
		transport_y = lerp(transport_y, Obj_warp_transport.target_y, 0.1);
		//show_debug_message([transport_x, transport_y]);
		}
		
	}
	
	
	var _camWidth = camera_get_view_width(view_camera[0]);
	var _camHeight = camera_get_view_height(view_camera[0]);

	//get camera target coordinates
	var _camX = transport_x - _camWidth/2; //how much of the view is subtracted
	var _camY = transport_y - _camHeight/2;

	//constrain the camera to room borders
	_camX = clamp(_camX, 0, room_width-_camWidth);
	_camY = clamp(_camY, 0, room_height-_camHeight);

	//set camera coordinates variables
	finalCamX += (_camX - finalCamX) * camTrailSpd;
	finalCamY += (_camY - finalCamY) * camTrailSpd;

	//set camera coordinates
	camera_set_view_pos(view_camera[0], _camX, _camY);
//	}
}



state_index = state_free;

global.shake = false; //control whether the screen should shake or not
shake_time30 = 30;
shake_time120 = 120;//control how long the screen shakes for
shake_magnitude = 0; //how hard the screen will shake
shake_fade = 0.25; //how fast or slow the shake effect will fade out after it is finished

global.shake_trigger1 = false;
global.shake_trigger2 = false;

global.room_big_elevator_change_room_height = false;