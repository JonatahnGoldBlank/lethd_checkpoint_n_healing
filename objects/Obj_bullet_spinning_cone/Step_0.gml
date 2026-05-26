if place_meeting(x, y, Obj_mainch_2)
	{
		alive = false;
		image_angle = 0;
		sprite_index = Spr_small_explosion;
	}

if alive
{
	image_angle = point_direction(x, y, Obj_mainch_2.x, Obj_mainch_2.y);
	if moving {
	move_towards_point(Obj_mainch_2.x, Obj_mainch_2.y, 0.5);
	}
}
if !alive
{
	moving = false;
	  if image_index > image_number -1
		{
			instance_destroy();
		}
}

//deal damage
if place_meeting(x, y, Obj_mainch_2)
{
	Scr_mainch_hp_deal(12);
}