spr_x += xspd;
if spr_x > room_width {
	spr_x = 0;
}

spr_y += yspd;
if spr_y > room_height {
	spr_y = 0;
}


bg_x += bg_spd;
if bg_x > room_width {
	bg_x = 0;
}

bg_y += bg_spd;
if bg_y > room_height {
	bg_y = 0;
}