

//call to draw the buttons
if place_meeting(x, y, Obj_mainch) && keyboard_check_pressed(ord("X"))
{
	 buttons_appeared = !buttons_appeared;
}



//make sure that for now the charecter won't move while the buttons are on screen
if buttons_appeared
{
	global.interactive = false;
	global.doing_puzzle = true;
	stand_on = Spr_puzzle1_buttons_red;
	//instance_create_depth(Obj_mainch.x, Obj_mainch.y, 0, Obj_mainch_prison);
	if !instance_exists(Obj_select)
	{
		instance_create_depth(buttons_row_x, buttons_row_y, 0, Obj_select);
	}
} else {global.interactive = true;
		global.doing_puzzle = false;};

if !buttons_appeared // && instance_exists(Obj_mainch_prison)
{
	instance_destroy(Obj_select);
//	instance_destroy(Obj_mainch_prison);
}

if buttons_appeared
{
	//navigating the buttons
	if keyboard_check_pressed(vk_right)
	{button_index += 1;}
	
	if keyboard_check_pressed(vk_left)
	{button_index -= 1;}
	
	if button_index > 3
	{button_index = 0};
	
	if button_index < 0
	{button_index = 3};
	
	
	if button_index == 0
	{
		stand_on = Spr_puzzle1_buttons_red;
		Obj_select.x = buttons_row_x};
		
	if button_index == 1
	{
		stand_on = Spr_puzzle1_buttons_purple;
		Obj_select.x = buttons_row_x + buttons_x + buttons_spaces};
		
	if button_index == 2
	{
		stand_on = Spr_puzzle1_buttons_green;
		Obj_select.x = buttons_row_x + 2*(buttons_x + buttons_spaces)};
		
	if button_index == 3
	{
		stand_on = Spr_puzzle1_buttons_pink;
		Obj_select.x = buttons_row_x + 3*(buttons_x + buttons_spaces);}
	
}


if keyboard_check_pressed(ord("Z")) && buttons_appeared
{
		//we don't want to much scoops though
		if instance_exists(Obj_red_scoop) || instance_exists(Obj_green_scoop)
		{
			able_create_scoops = false;
		} else {able_create_scoops = true};
	
		Obj_select.image_blend = c_yellow;
		alarm_set(0, 30);
	
		//---------------------launch the ice cream scoops--------------------------------//
		if stand_on == Spr_puzzle1_buttons_red && able_create_scoops == true
		{
			instance_create_layer(red_cone_x, red_cone_y, "scoops", Obj_red_scoop);	
			//able_create_scoops = false;
		}
		
		if stand_on == Spr_puzzle1_buttons_green && able_create_scoops == true
		{
			instance_create_layer(green_cone_x, green_cone_y, "scoops", Obj_green_scoop);	
			//able_create_scoops = false;
		}
		
		if stand_on == Spr_puzzle1_buttons_purple && able_create_scoops == true
		{
			instance_create_layer(purple_cone_x, purple_cone_y, "scoops", Obj_purple_scoop);
		}
		
		if stand_on == Spr_puzzle1_buttons_pink && able_create_scoops == true
		{
			instance_create_layer(pink_cone_x, pink_cone_y, "scoops", Obj_pink_scoop);
		}
}




