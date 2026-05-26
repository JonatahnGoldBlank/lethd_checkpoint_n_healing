Scr_patron(move_spd, grav, face);
/*
image_xscale = sign(move_spd);
	grav = 4;
	
	//face = sign(move_spd);

	if (place_meeting(x, y + grav, Obj_wall) || place_meeting(x, y + grav, Obj_semiSolidPlat)){ //if the enemy is standing on top the wall
		grav = 0;
		
			if move_spd != 0 {
			if place_meeting(x + move_spd, y, [Obj_wall, Obj_semiSolidPlat])
			|| !place_meeting(x + sign(move_spd)*(sprite_get_width(sprite_index)), y + 4, [Obj_wall, Obj_semiSolidPlat])
				{
					move_spd = -move_spd;
				}
			}
		x += move_spd;
	} else y += grav;
	
	//make the enemy go all the way down if falling
	if (place_meeting(x, y + grav, [Obj_wall, Obj_semiSolidPlat])){
		//grav = 0;
		while !(place_meeting(x, y+1, [Obj_wall, Obj_semiSolidPlat])){
			y ++;
		}
	}