if (instance_exists(Obj_mainch))
{
	if (((Obj_mainch.x < x + bound_x) && (Obj_mainch.x >= x))
	|| ((Obj_mainch.x > x - bound_x) && (Obj_mainch.x < x)))
	&& ((Obj_mainch.y < y + bound_y) && (Obj_mainch.y >= y))
	{
		in_range = true;
	} else {in_range = false};
}

if in_range {image_index = 1} else if !in_range {image_index = 0};