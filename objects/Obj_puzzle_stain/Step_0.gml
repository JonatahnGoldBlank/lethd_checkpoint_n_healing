if image_index == 0
{visible = false;} else {visible = true};


if place_meeting(x, y, Obj_red_scoop)
{
	if other.image_index = 0
	{
		randomize();
		other.image_index = irandom_range(1, 3);
	}
	other.image_blend = c_red;
}

if place_meeting(x, y, Obj_green_scoop)
{
	if other.image_index = 0
	{
		randomize();
		other.image_index = irandom_range(1, 3);
	}
	other.image_blend = c_green;
}

if place_meeting(x, y, Obj_purple_scoop)
{
	if other.image_index = 0
	{
		randomize();
		other.image_index = irandom_range(1, 3);
	}
	other.image_blend = c_purple;
}

if place_meeting(x, y, Obj_pink_scoop)
{
	if other.image_index = 0
	{
		randomize();
		other.image_index = irandom_range(1, 3);
	}
	other.image_blend = c_fuchsia;
}

if (inst_stain1.image_blend = c_green
	&& inst_stain2.image_blend = c_red
	&& inst_stain3.image_blend = c_red
	&& inst_stain4.image_blend = c_fuchsia
	&& inst_stain5.image_blend = c_purple
	&& inst_stain6.image_blend = c_fuchsia)
	{
		global.puzzle_complete = 1;
	}

