yspd += grav;

if moving_left
{image_xscale = 1;}

if moving_right
{image_xscale = -1;}

if place_meeting(x, y + yspd, Obj_barrel_wall_left)
{
	moving_right = false;
	moving_left = true;
	x -= move_spd;
	if (place_meeting(x, y + yspd, Obj_barrel_wall_left))
	{
		yspd = 0;
	}
}

if place_meeting(x, y + yspd, Obj_barrel_wall_right)
{
	moving_left = false;
	moving_right = true;
	x += move_spd;
	if (place_meeting(x, y + yspd, Obj_barrel_wall_right))
	{
		yspd = 0;
	}
}

y += yspd;

if (x > (room_width - sprite_width/2)) ||  (y > (room_height - sprite_width/2))
{
	instance_destroy(other);
}

//--------------------------deal damage------------------------//

if instance_exists(Obj_mainch)
{
		if place_meeting(x, y, Obj_mainch)
		{
			Scr_mainch_hp_deal(3);
		} 
}