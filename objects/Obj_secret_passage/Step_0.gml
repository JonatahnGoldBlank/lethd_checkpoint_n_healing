if from_right
{
	if place_meeting(x + distance_reveal, y, Obj_mainch_2) 
	|| place_meeting(x, y, Obj_mainch_2) 
	{
	//	show_debug_message("should've happend right");
	fade_timer --;
		image_alpha = fade_timer / fade_duration;
		if image_alpha <= 0
		{
			fade_timer = 0;
			image_alpha = 0; //completley transparent
		}
	} else if image_alpha < 1
	{fade_timer ++;
		image_alpha = fade_timer / fade_duration;
		if image_alpha >= 1
			{
				image_alpha = 1;
			}
	}
}

if from_left
{
	if place_meeting(x - distance_reveal, y, Obj_mainch_2)
	|| place_meeting(x, y, Obj_mainch_2) 
	{
	//	show_debug_message("should've happend right");
	fade_timer --;
		image_alpha = fade_timer / fade_duration;
		if image_alpha <= 0
		{
			fade_timer = 0;
			image_alpha = 0; //completley transparent
		}
	} else if image_alpha < 1
	{fade_timer ++;
		image_alpha = fade_timer / fade_duration;
		if image_alpha >= 1
			{
				image_alpha = 1;
			}
	}
}

if from_up
{
	if place_meeting(x, y - distance_reveal, Obj_mainch_2)
	|| place_meeting(x, y, Obj_mainch_2) 
	{
	//	show_debug_message("should've happend right");
	fade_timer --;
		image_alpha = fade_timer / fade_duration;
		if image_alpha <= 0
		{
			fade_timer = 0;
			image_alpha = 0; //completley transparent
		}
	} else if image_alpha < 1
	{fade_timer ++;
		image_alpha = fade_timer / fade_duration;
		if image_alpha >= 1
			{
				image_alpha = 1;
			}
	}
}

if from_down
{
	if place_meeting(x, y + distance_reveal, Obj_mainch_2)
	|| place_meeting(x, y, Obj_mainch_2) 
	{
	//	show_debug_message("should've happend right");
	fade_timer --;
		image_alpha = fade_timer / fade_duration;
		if image_alpha <= 0
		{
			fade_timer = 0;
			image_alpha = 0; //completley transparent
		}
	} else if image_alpha < 1
	{fade_timer ++;
		image_alpha = fade_timer / fade_duration;
		if image_alpha >= 1
			{
				image_alpha = 1;
			}
	}
}

global.fake_tiles_alpha = image_alpha;