if place_meeting(x, y, Obj_mainch_2)
{
	if global.mainch_hp < global.mainch_max_hp
	//elimiate the ability to grab the healer if your hp couldn't be higher
	{
		if keyboard_check_pressed(ord("X"))
		{
			Scr_mainch_hp_heal(30);
			healed = true;
		}
	}
}

if healed {instance_destroy();}


y = Scr_wave(origin_y + 10, origin_y - 10, 2, 0);