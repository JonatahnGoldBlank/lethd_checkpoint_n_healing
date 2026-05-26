if instance_exists(Obj_camera){
//get camera size
var _camWidth = camera_get_view_width(view_camera[0]);
var _camHeight = camera_get_view_height(view_camera[0]);

//get camera target coordinates
if (Obj_camera.state_index == Obj_camera.state_free){
_camX = Obj_mainch_2.x - _camWidth/2; //how much of the view is subtracted
_camY = Obj_mainch_2.y - _camHeight/2;
} else {
	if (instance_exists(Obj_camera_slide_follower)){
		_camX = Obj_camera_slide_follower.x - _camWidth/2;
		_camY = Obj_camera_slide_follower.y - _camHeight/2;
	}
}

//constrain the camera to room borders
_camX = clamp(_camX, 0, room_width-_camWidth);
_camY = clamp(_camY, 0, room_height-_camHeight);



if (global.shake) && (Obj_camera.state_index == Obj_camera.state_free)
{ 
   shake_time -= 1; 
   var _shakeX = choose(_camX -shake_magnitude, _camX + shake_magnitude); 
   var _shakeY = choose(_camY -shake_magnitude, _camY + shake_magnitude); 
   camera_set_view_pos(view_camera[0], _shakeX, _shakeY); 

   if (shake_time <= 0) 
   { 
      shake_magnitude -= shake_fade; 

      if (shake_magnitude <= 0) 
      { 
         camera_set_view_pos(view_camera[0], _camX, _camY); 
         global.shake = false; 
      } 
   } 
} 

if (Obj_camera.state_index != Obj_camera.state_free){shake_time = 0};

}
 