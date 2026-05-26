
if (my_caller != noone) && !met_puzzle_button{
	dir = my_caller.image_angle;
	image_angle = dir;
}

x += lengthdir_x(spd, dir);
y += lengthdir_y(spd, dir);

Scr_destroy_when_out_of_room();

var damage = 14;
if (place_meeting(x, y, Obj_mainch_2)){
	Scr_mainch_hp_deal(damage);
}

if (my_origin_wall != noone){
	//show_debug_message("adbsd");
	if (place_meeting(x, y, [Obj_wall, Obj_wallGrab]) && !(place_meeting(x, y, my_origin_wall))){
		instance_destroy();
	}
} else {
	if (place_meeting(x, y, [Obj_wall, Obj_wallGrab]) && !(place_meeting(x, y, Obj_shooter_fl1_obst))){
		instance_destroy();
	}
}

//change direction if meeting the puzzle button
if (place_meeting(x, y+spd, Obj_gridbox_puzzle_button)) && !met_puzzle_button {
	dir = dir + 180;
	image_xscale = sin(dir);
	audio_play_sound(Snd_little_ping, 100, false);
	met_puzzle_button = true;
}

var explosion_target = Obj_shooter_fl1_obst;
if (my_caller != noone){
	if (met_puzzle_button){
		if !made_explosion{
			if (place_meeting(x, y, explosion_target)){
				//create explosion
				instance_create_depth(explosion_target.x - 15, explosion_target.y, depth, Obj_realistic_explosion);
				instance_destroy(explosion_target);
				made_explosion = true;
				instance_destroy();
			}
		}
	}
}

