//exit if there's no player in the room
//if !instance_exists(Obj_mainch) exit; 

//if !instance_exists(Obj_mainch) 
//{
//	show_debug_message("no cam instance");
//}

//get camera size
var _camWidth = camera_get_view_width(view_camera[0]);
var _camHeight = camera_get_view_height(view_camera[0]);

//get camera target coordinates at the start if the room
var _camX = Obj_mainch_2.x - _camWidth/2; //how much of the view is subtracted
var _camY = Obj_mainch_2.y - _camHeight/2;

//constrain the camera to room borders
_camX = clamp(_camX, 0, room_width-_camWidth);
_camY = clamp(_camY, 0, room_height-_camHeight);

//set cam coordinates at the start of the room
finalCamX = _camX;
finalCamY = _camY;