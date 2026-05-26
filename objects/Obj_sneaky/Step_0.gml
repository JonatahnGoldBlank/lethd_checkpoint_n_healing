
if jumping == false
{
	sprite_index = idle_spr;
}


if instance_exists(Obj_mainch)
{
	
	//if x == Obj_mainch.x || x == Obj_mainch.x + 0.5 || x == Obj_mainch.x - 0.5 
	if x < Obj_mainch.x + sprite_width/2 && x > Obj_mainch.x - sprite_width/2 && y < Obj_mainch.y
	{
		
		if alarm[0] < 0
		{
			alarm_set(0, 15);
			show_debug_message("cc");
		}
	}// show_debug_message("my x aint");
}


if instance_exists(Obj_mainch)
{
	if jumping == true
	{
		if place_meeting(x, y, Obj_mainch)
		{
			global.mainch_hp -= 1;
		} 
	}
}

