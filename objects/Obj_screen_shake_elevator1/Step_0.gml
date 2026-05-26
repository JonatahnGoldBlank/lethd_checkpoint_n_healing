if instance_exists(Obj_big_elevator_plat)
{
//get camera size
var _camWidth = camera_get_view_width(view_camera[0]);
var _camHeight = camera_get_view_height(view_camera[0]);

//get camera target coordinates
var _camX =  Obj_mainch.x - _camWidth/2; //how much of the view is subtracted
var _camY = Obj_big_elevator_plat.y  -30 - _camHeight;

//constrain the camera to room borders
_camX = clamp(_camX, 0, room_width-_camWidth);
_camY = clamp(_camY, 0, 2820 -_camHeight);



if (global.shake) 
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
}
 
 