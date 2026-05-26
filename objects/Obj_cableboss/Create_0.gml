origin_x = x;
origin_y = y;

//----------------globals----------------//
y_anchor = 270;
lights_on = true;
phase_num = 1;

attack_index = 0;

//----------------intro---------------//
intro_time = 3 * 60;
intro_timer = intro_time;

state_intro = function(){
	y = Scr_wave(origin_y - 30, origin_y + 30, 2, 1);
	intro_timer --;
	if (intro_timer <= 0){
		state_index = state_idle;
		intro_timer = intro_time;
	}
}

//-------------idle-------------//
x_leftbound = 120;
x_rightbound = 600;
idle_wait_time = 1 * 60;
idle_wait_timer = idle_wait_time;

state_idle = function(){
	
	var ph1_attacks_arr = [state_annoy_minions, state_jump];
	var ph1_attack_num = array_length(ph1_attacks_arr);

	
	x = Scr_wave(x_leftbound, x_rightbound, 1, 0);
	idle_wait_timer --;
	if (idle_wait_timer <= 0){
		//state_index = ph1_attacks_arr[attack_index];
		state_index = state_electrify_floor;
	}
	
	//attack index reset loop
	if (attack_index >= (ph1_attack_num - 1)){
		attack_index = 0;
	}
}

//---------------jump----------------//
readyjump_time = 0.5 * 60;
readyjump_timer = readyjump_time;
jumpback_spd = 8;
jump_spd = 15;

state_jump = function(){
	readyjump_timer --;
	
	if (readyjump_timer > 0){
		if !(place_meeting(x, y - jumpback_spd, Obj_wall)){
			y -= jumpback_spd;
		}
	}
	if (readyjump_timer <= 0){
		if !(place_meeting(x, y, Obj_wall)){
			y += jump_spd;
		}
		if (place_meeting(x, y + jump_spd, Obj_wall)){
			attack_index ++;
			state_index = state_stuckafterjump;
			readyjump_timer = readyjump_time;
		}
	}
}

//------------------stuck after jump-------------------//
stuck_time = 1 * 60;
stuck_timer = stuck_time;
created_shockers = false;
return_spd = 10;
jump_shook_screen = false;
state_stuckafterjump = function(){
	//shake screen
	if !jump_shook_screen{
		Scr_screen_shake(1*60, 2, 0.5);
		jump_shook_screen = true;
	}
	//create shockers
	if !created_shockers {
		instance_create_depth(bbox_left,bbox_bottom, depth, Obj_blast_s1_left);
		instance_create_depth(bbox_right,y, bbox_bottom, Obj_blast_s1_right);
		created_shockers = true;
	}
	stuck_timer --;
	if (stuck_timer <= 0){
		if (y > y_anchor){
			y -= return_spd;
			if y <= y_anchor {
				y = y_anchor;
				state_index = state_idle;
				created_shockers = false;
				stuck_timer = stuck_time;
				jump_shook_screen = false;
			}
		}
	}
}

//----------------------create minions------------------------------//
state_minions_time = 2 * 60;
state_minions_timer = state_minions_time;
ph1_create_minion_time = 0.5 * 60;
ph1_create_minion_timer = ph1_create_minion_time;

state_annoy_minions = function(){
	image_blend = c_red;
	state_minions_timer --;
	if (state_minions_timer <= 0){
		attack_index ++;
		state_index = state_idle;
		image_blend = c_white;
		ph1_create_minion_timer = ph1_create_minion_time;
		state_minions_timer = state_minions_time;
	}
	ph1_create_minion_timer --;
	var minionx = irandom_range(x_leftbound, x_rightbound);
	var miniony = 30;
	if (ph1_create_minion_timer <= 0){
		instance_create_depth(minionx, miniony, 0, Obj_cableboss_minion);
		ph1_create_minion_timer = ph1_create_minion_time;
	}
}

//------------------electrify floor-------------------//
created_pipes = false;
pipe_move_time = 4 * 60;
pipe_move_timer = pipe_move_time;
electrify_wait_time = 6 * 60;
electrify_wait_timer = electrify_wait_time;
electrify_time = 2 * 60;
electrify_timer = electrify_time;
created_electricity_laser = false;
l_pipe = noone;
r_pipe = noone;
laser = noone;
state_electrify_floor = function(){
	
	image_blend = c_yellow;
	var electrify_y = 450;
	if !created_pipes{
	//create_pipes for electryfing
		l_pipe = instance_create_depth(0, electrify_y, depth-1, Obj_laser_pipe);
		r_pipe = instance_create_depth(room_width, electrify_y, depth-1, Obj_laser_pipe);
		var pipe_width = sprite_get_width(Spr_laser_pipe);
		//sete their position and speed
		l_pipe.x = 0 - pipe_width/2;
		r_pipe.x = room_width + pipe_width/2;
		l_pipe.image_xscale = -1;
		
		r_pipe.image_speed = 0;
		l_pipe.image_speed = 0;
		
		created_pipes = true;
	}
	//move them to the inside
	var pipe_move_spd = 0.5;
	pipe_move_timer --;
	if pipe_move_timer >= 0 {
		l_pipe.x += pipe_move_spd;
		r_pipe.x -= pipe_move_spd;
	}
	//stop pipe move timer and play pipe animation
	if (pipe_move_timer <= 0) {
		pipe_move_timer = 0
		if instance_exists(r_pipe){
			r_pipe.image_speed = 1;
		}
		if instance_exists(l_pipe){
		l_pipe.image_speed = 1;
		}
	};
	
	//set laser
	electrify_wait_timer --;
	if electrify_wait_timer <= 0 {
		//start electryfing and get the timer for that
		electrify_timer --;
		if electrify_timer > 0 {
			if !created_electricity_laser {
				//create a chain of the laser block to make the beam long
				var laser_spr = Spr_laser_beam;
				var cell_width = sprite_get_width(laser_spr);
				var laser_cells_num = 10 * cell_width;
				//laser positions
				var laser_x = 120;
				for (var i = 0; i < laser_cells_num; i += cell_width){
					laser = instance_create_depth(laser_x + i, electrify_y, depth-2, Obj_cable_boss_electricity);
				}
				created_electricity_laser = true;
			}
		}
	}
	if (electrify_wait_timer <= 0) {electrify_wait_timer = 0};
	
	//set pipes animations speed to zero while the laser exists
	if instance_exists(r_pipe){
		if instance_exists(l_pipe){
			if instance_exists(Obj_cable_boss_electricity){
					r_pipe.image_speed = 0;
					r_pipe.image_index = r_pipe.image_number -1;
					l_pipe.image_speed = 0;
					l_pipe.image_index = l_pipe.image_number -1;
			}
		}
	}
	
	//destroy laser and stop the timer
	if (electrify_timer <= 0) {
		electrify_timer = 0
		if instance_exists(Obj_cable_boss_electricity){
			instance_destroy(Obj_cable_boss_electricity);
		}
		if instance_exists(l_pipe){
		l_pipe.x -= pipe_move_spd
		l_pipe.image_speed = -1;
			if (l_pipe.image_index >= 0){
				l_pipe.image_speed = 0;
			}
		};
		if instance_exists(r_pipe){
		r_pipe.x += pipe_move_spd;
		r_pipe.image_speed = -1;
			if (r_pipe.image_index >= 0){
				r_pipe.image_speed = 0;
			}
		}
	};
	
	//delete pipes and laser
	
	
	
}


//-------------------------transition to phase two------------------//
chargepoint_x = 360;
chargepoint_y = 150;
ph2_react_time = 3 * 60;
ph2_react_timer = ph2_react_time;
gocharge_spd = 4;
state_transition_phase2 = function() {
	var dir = point_direction(x, y, chargepoint_x, chargepoint_y);
	x = lengthdir_x(gocharge_spd, dir);
	y = lengthdir_y(gocharge_spd, dir);
}


state_lightnings_attack = function(){
	
}

state_index = state_intro;

//
