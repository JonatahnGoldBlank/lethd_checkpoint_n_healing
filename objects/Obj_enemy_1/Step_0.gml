//make enemy go in loop

if horizontal_movement == true
	{
		if global.enemy_to_point == undefined
		{
			global.enemy_to_point = 1;
		}
		
		if global.enemy_to_point == 1
		{
			image_xscale = -1;
			move_towards_point(target_x_right, y, move_speed);
		//	show_debug_message("mobing to the right");
			if distance_to_point(target_x_right, y) < move_speed
			{
				global.enemy_to_point = 2;
			}
		} else if global.enemy_to_point == 2
		{
			image_xscale = 1;
			move_towards_point(target_x_left, y, move_speed);
		//	show_debug_message("mobing to the left");
			if distance_to_point(target_x_left, y) < move_speed
			{
				global.enemy_to_point = 1;
			}
		}
	}
	
if place_meeting(x, y, Obj_mainch)
{
	global.ready_to_battle = true;
	//draw_sprite(Spr_battle_summon, image_index, x - 50, y - 50);
	move_speed = 0;
	if alarm[0] < 0
	{
		alarm_set(0, 120)
	}
}

//desperatly trying make the enemy like a wall. later needs to be moved to the parent enemy

if horizontal_movement == true
{
	if global.enemy_to_point == 1 //moving to the right
	{
		if place_meeting(x, y +1, Obj_mainch)
		{
			Obj_mainch.x += move_speed;
		}
	}
}

