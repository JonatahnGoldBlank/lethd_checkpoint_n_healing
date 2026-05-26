//event_inherited();

x -= spd;
exist_timer --;

if (place_meeting(x - spd, y - 1, Obj_wall)) 
	|| (exist_timer <= 0)
	|| (!place_meeting(x, y + 1, [Obj_wall, Obj_semiSolidPlat]))
	{
	instance_destroy();
}

image_alpha = (exist_timer/exist_time);