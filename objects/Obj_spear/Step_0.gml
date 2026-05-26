if instance_exists(Obj_mainch)
{
	
		if place_meeting(x, y, Obj_mainch)
		{
			global.mainch_hp -= damage;
		} 
}

if !instance_exists(Obj_big_elevator_plat)
	{
		instance_destroy();
	}
	
if x > (room_width + sprite_width) || y > (room_height + sprite_height)
{instance_destroy()};