xspd = 0;
yspd += 0.1;

if keyboard_check(vk_right)
{
	xspd =+ 3;
}

if keyboard_check(vk_left)
{
	xspd =- 3;
}

if place_meeting(x, y +1, Obj_wall)
{
	yspd = 0;
	if keyboard_check(vk_up)
	{
		yspd =- 4;
	}
}



move_and_collide(xspd, yspd, Obj_wall);