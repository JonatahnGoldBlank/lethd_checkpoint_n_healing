if bottom_wall
	{
	if global.room_big_elevator_change_room_height == false
	{
		instance_destroy();
	}
}

if right_wall
	{
	if global.room_big_elevator_change_room_height == false
	{
		y = 2670;
	}
}