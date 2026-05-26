xspd = 0;
yspd = 0;
move_spd = 2;


if  keyboard_check(vk_space)
	{
		move_spd = faster_move_spd;
	}

if keyboard_check(vk_right)
{
	xspd =+ move_spd;
	
	
}

if keyboard_check(vk_left)
{
	xspd =- move_spd;
}

if keyboard_check(vk_down)
{
	yspd =+ move_spd;
}

if keyboard_check(vk_up)
{
	yspd =- move_spd;
}



move_and_collide(xspd, yspd, Obj_arena_walls);

//image_angle += 3;


