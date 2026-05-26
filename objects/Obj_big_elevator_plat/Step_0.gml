

if place_meeting(x, y-1, Obj_mainch)
{
	//global.shake_trigger1 = true;
	if alarm[0] < 0 && !shook0 
	{
		alarm_set(0, 120);
	}
}

if y >= target_y
{
	move_spd = 0;
	if !shook
	{
		//shake the screen when hitting the ground
		//Scr_screen_shake_elevator1(5, 1, 0.25);
		if alarm[3] < 0
		{
			alarm_set(3, 1);
		}
	} 
	
	//global.shake_trigger1 = true;
	//global.shake_time = 60;  
}

if allow_moving == true
{y += move_spd};

if y == 700 {
first_attack = true;
};

if y == 1150 {
first_attack = true;
};

if y == 1580{
	third_attack = true;
}

if y == 2000
{
	brick_attack = true;
}



if first_attack || second_attack
{
	if !instance_exists(Obj_safe_zone)
	{
		instance_create_depth(x,y, -10, Obj_safe_zone);
		if alarm[1] < 0
		{alarm_set(1, 180)};
	}
} else {instance_destroy(Obj_safe_zone);
	first_attack = false;
	second_attack = false;};
	
if instance_exists(Obj_spear)
{
	Obj_spear.y += move_spd;
}

if third_attack
{
	if alarm[4] < 0
	{alarm_set(4, 160)};	
}

if brick_attack
{
	if alarm[6] < 0
	{
		
		alarm_set(6, 120);
		
	}
}

if third_att_spear_movement && instance_exists(Obj_big_elevator_plat)
{
	third_att_spear_excelaration += 0.1;
	Obj_spear.x -= third_att_spear_excelaration;
}






if place_meeting(x, y-1, Obj_mainch)
{
	global.collision_number_spamton = 1;
}
