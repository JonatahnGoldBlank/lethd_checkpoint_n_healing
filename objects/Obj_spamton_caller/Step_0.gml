if global.collision_number_spamton == 2
{
	global.room_big_elevator_change_room_height = false;
	if instance_exists(Obj_big_elevator_plat)
	{
		if (Obj_mainch.y > Obj_big_elevator_plat.y - 30) && Obj_mainch.y < Obj_big_elevator_plat.y + 30
		{
			instance_destroy(Obj_big_elevator_plat);
		}
	}
}