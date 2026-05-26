if place_meeting(x, y, Obj_mainch) && gate == true
{
	global.interactive = false;
	if alarm[0] < 0
	{
		alarm_set(0, 90);
	}
	
	if instance_exists(Obj_peach_barrel) && instance_exists(Obj_barrel_debris_control)
	{
		instance_destroy(Obj_peach_barrel);
		instance_destroy(Obj_barrel_debris_control);
	}
}