/*if !place_meeting(x, y > Obj_wall.y, Obj_wall)
{
	if keyboard_check_pressed(vk_up)
	{
		Obj_mainch.y -= global.pull_force;
		grav = 0;
	}
	
	if keyboard_check_pressed(vk_down)
	{
		Obj_mainch.y += global.pull_force;
	}
}