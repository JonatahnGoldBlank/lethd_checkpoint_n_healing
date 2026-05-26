if place_meeting(x, y - 1, Obj_mainch) && !met
{
	if alarm[0] < 0
	{
	alarm_set(0, 20)
	}
}

if met && !attack
{
	if alarm[1] < 0
	{
		alarm_set(1, 20);
	}
}

if attack
{
	if alarm[2] < 0
	{
		alarm_set(2, 300);
	}
}