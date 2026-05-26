origin_x = x;
origin_y = y;

bound_x = 130;
bound_y = 130;

player_near = false;
react_time = 1.2 * 60;

backoff_timer = 0.5 * 60;
backoff_spd = 1;
launch_spd = 3;

stuck_timer = 1.5 * 60;

target = 0;

micro_amount = 0.005;

goback_timer = 2 * 60;

hurt_time = 0.7 * 60;

damage = 14;

state_idle = function() {
	x = Scr_wave(origin_x + 10, origin_x - 10, 1.4, 0);

	if point_in_rectangle(Obj_mainch_2.x, Obj_mainch_2.y, x - bound_x, y - bound_y, x + bound_x, y + bound_y) {
		player_near = true;
	}else player_near = false;
	
	if player_near {
		react_time --;
	}
	
	if react_time <= 0 {
		bwingo_state = state_attack;
		react_time = 1.2 * 60;
	}
}

state_attack = function () {
	if instance_exists(Obj_mainch_2){
		backoff_timer --;
		if backoff_timer > 0 {
			y -= backoff_spd;
		}
		
		if backoff_timer == 0 {
			target = point_direction(Obj_mainch_2.x, Obj_mainch_2.y, x, y);
		}
		
		image_angle = target;
		if backoff_timer < 0 {
			x -= lengthdir_x(launch_spd, target);
			y -= lengthdir_y(launch_spd, target);
			
			if place_meeting(x, y, Obj_wall) || place_meeting(x, y, Obj_mainch_2){
				bwingo_state = state_stuck;
				backoff_timer = 0.5 * 60;
			}
			
			if place_meeting(x, y, Obj_mainch_2) {
				Scr_mainch_hp_deal(2);
			}
		}
	}
}

state_stuck = function(){
	
	//var nearestwall = instance_nearest(x, y, Obj_wall);
	
	target = point_direction(Obj_mainch_2.x, Obj_mainch_2.y, x, y);

	x -= lengthdir_x(micro_amount, target);
	y -= lengthdir_y(micro_amount, target);
	
	image_xscale -= micro_amount;
	image_yscale -= micro_amount;
	
	if (image_xscale && image_yscale) <= 0 {
		x = origin_x;
		y = origin_y;
		bwingo_state = state_idle;
		image_xscale = 1;
		image_yscale = 1;
	}
}

state_hurt = function () {
	image_speed = 0;
	hurt_time --;
	if hurt_time <= 0{
		bwingo_state = state_idle;
		image_speed = 1;
		hurt_time = 0.7 * 60;
	}
}
bwingo_state = state_idle;