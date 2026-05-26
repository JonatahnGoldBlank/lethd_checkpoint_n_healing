var puzzle_h = 300;

var target_x = xstart;
var target_y = ystart + puzzle_h;

if !collision_line(x, y, target_x, target_y, Obj_gridbox_puzzle_unit, false, true){
	if !path_clear {
		path_clear = true;
		global.plot.fl1_gridbox_puzzle_janitor_key_solved = true;
		audio_play_sound(Snd_snap1, 1, false, 0.5);
	}
}

if path_clear {
	
	var fall_spd = 1;
	if falling {	
		y += fall_spd;
		image_angle += 3;
	}
	
	var floor_y = room_height - 90;
	
	if (y > (floor_y + fall_spd)){ //touching the floor
		falling = false;
		y = room_height - 90; //snap y
	}
}

//shader
if !falling {
	shader_size = Scr_wave(1, 1.2, 1, 0);
	shader_alpha = Scr_wave(1, 0.5, 1, 0);
}

