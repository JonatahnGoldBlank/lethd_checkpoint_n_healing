
if place_meeting(x, y, Obj_mainch) && instance_exists(Obj_mainch) 
{
	instance_create_depth(Obj_mainch.x, Obj_mainch.y, 0, Obj_camera_slide_follower);
	draw_sprite(Sprite77, 0, 0, 0);
	global.interactive = false;
	global.slide_room_camera = true;
	instance_destroy();
}