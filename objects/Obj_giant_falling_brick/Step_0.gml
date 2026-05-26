y += move_spd;

if place_meeting(x, y, Obj_mainch)
{
	Scr_mainch_hp_deal(7);
}

//destroy when out of room
if (x > (room_width - sprite_width/2)) ||  (y > (room_height - sprite_width/2))
{
	//global.shake = false;
	instance_destroy();
}

//Scr_screen_shake(60, 2, 0.25);