


/*
var _begin_slide = false;

if room == Rm_slide
{
	
	if global.slide_room_camera
	{
		following_mainch = false;
	//	moving_y = true;
		
		_begin_slide = true;
	}
	if _begin_slide {
		
		var _1half = true;
		//var _2half = false;
		
		move_towards_point(x, turn_point_1_y, move_spd_y);
		
		if y == turn_point_1_y && _1half{
			if !instance_exists(Obj_slide_slider)
			{instance_create_depth(200, 200, -99999999999, Obj_slide_slider);}
			move_towards_point(turn_point_2_x, y, move_spd_x);
			_1half = false;}
			
		if x == turn_point_2_x {
			move_towards_point(x, turn_point_3_y, move_spd_y);
		}
		
		if y == turn_point_3_y {
			move_towards_point(turn_point_4_x, y, move_spd_x);
		}
		
		if x == turn_point_4_x {
			move_towards_point(x, turn_point_5_y, move_spd_y);
		}
		
		if y == turn_point_5_y &&!_1half {
			move_towards_point(turn_point_6_x, y, move_spd_x);
		}
		
		if x == turn_point_6_x {
			_begin_slide = false;
		}
		
	}
	
	/*
	if !following_mainch && moving_y == true
	{
		y -= move_spd_y;
	}
	
	if (y <= turn_point_1_y)
	{
		moving_y = false;
		move_spd_y = 0;
		if !instance_exists(Obj_slide_slider)
		{
			instance_create_depth(200, 200, -99999999999, Obj_slide_slider);
		}
		//instance_destroy();
		moving_x = true;
		
	}
	
	if !following_mainch && moving_x == true
	{
		x += move_spd_x;
	}
	
	if x >= turn_point_2_x
	{
		show_debug_message("!@!@");
		moving_x = false;
		move_spd_x = 0;
	}*/
	
//}

//show_debug_message(following_mainch);