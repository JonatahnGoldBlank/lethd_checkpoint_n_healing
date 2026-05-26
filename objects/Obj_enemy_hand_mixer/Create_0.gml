spr_idle = Spr_hand_mixer_idle;
spr_hurt = Spr_hand_mixer_hurt;

chase_spd = 0.75;
damage = 12;
face = 1;

change_dot_time = 1 * 60;
change_dot_timer = change_dot_time;
found_random_dot = false;

origin_rad = 210;

rand_p_x = 0;
rand_p_y = 0;

hurt_time = 60;
hurt_timer = hurt_time;

player_rad = 90;
player_rad_small = 20;

backoff_spd = 5;
backing_off = false;
xspd = 0;
yspd = 0;

//------------------//
myhp = 30;
immune = false;
immune_time = 60;
immune_timer = immune_time;

blink_time = 0;
blink_interval = 4;

can_hurt = true;

function state_idle(){	
	can_hurt = true;
	xspd = 0;
	yspd = 0;
	sprite_index = spr_idle;
	image_speed = 1;
	var _rad = 180;
	if instance_exists(Obj_mainch_2){
		var xx = Obj_mainch_2.x;
		var yy = Obj_mainch_2.y;
		//if player is close to the enmy, start following it
		if (point_in_circle(xx, yy, x, y, _rad)){
			state_index = state_pursue;
		}
	}
}

function state_pursue(){
	can_hurt = true;
	sprite_index = spr_idle;
	image_speed = 1.3;
	
	//go back if gone to far
	if (point_distance(x, y, xstart, ystart) > origin_rad){
		state_index = state_return;
	}
	
	if (instance_exists(Obj_mainch_2)){
		var xx = Obj_mainch_2.x;
		var yy = Obj_mainch_2.y;
		
		image_xscale = sign(xx-x);
		
		//find random dot next to the player
		var player_rad = 90;
		if !(found_random_dot){
			var p = get_random_dot_in_circle(player_rad, xx, yy);
			rand_p_x = p[0];
			rand_p_y = p[1];
			found_random_dot = true;
		}
		//make point move relative to the player
		var x_offset = rand_p_x - xx;
		var y_offset = rand_p_y - yy;
		rand_p_x = xx + x_offset;
		rand_p_y = yy + y_offset;
		
	//	move_towards_point(rand_p_x, rand_p_y, chase_spd);
		var dir = point_direction(x, y, rand_p_x, rand_p_y);
		xspd = lengthdir_x(chase_spd, dir);
		yspd = lengthdir_y(chase_spd, dir);
		
		change_dot_timer --;
		if (change_dot_timer <= 0) {
			change_dot_timer = change_dot_time;
			found_random_dot = false;
		}
	}
}

function state_return() {
	var spd_rtrn = chase_spd;
	if (point_distance(x, y, xstart, ystart) > abs(origin_rad - chase_spd)){
		var rtrn_dir = point_direction(x, y, xstart, ystart);
		xspd = lengthdir_x(spd_rtrn, rtrn_dir);
		yspd = lengthdir_y(spd_rtrn, rtrn_dir);
	} 
	
	image_xscale = sign(xstart - x);
	
	if point_in_circle(x, y, xstart, ystart, 30){ //make sure the enemy gets close enough to origin point
		state_index = state_idle;
	}
}


function state_hurt(){
	can_hurt = true;
	sprite_index = spr_hurt;
	image_speed = 1;
	hurt_timer--;
	
	if (instance_exists(Obj_mainch_2)){
		//change xscale if timer is 0
		var xx = Obj_mainch_2.x;
		var yy = Obj_mainch_2.y;
	//	image_xscale = sign(xx-x);
	backing_off = true;
	if (backing_off){
			//backoff to the opposit direction with the player
			var dir = point_direction(x, y, xx, yy);
			xspd = lengthdir_x(backoff_spd, dir + 180);
			yspd = lengthdir_y(backoff_spd, dir + 180);
		}
	}
	if (place_meeting(x + xspd, y, [Obj_wall, Obj_wallGrab])) || (place_meeting(x, y+ yspd, [Obj_wall, Obj_wallGrab])){
		hurt_timer = 0;
		xspd = 0;
		yspd = 0;
	}
	//return to idle 
	if (hurt_timer <= 0) {
		if myhp > 0 {
			state_index = state_pursue;
			hurt_timer = hurt_time;
			backing_off = false;
		}
		//go to defeat state
		if (myhp <= 0) {
			state_index = state_defeat;
		}
	}
}
	
function state_defeat(){
	can_hurt = false;
	image_alpha -= 0.05;
	if (image_alpha <= 0){instance_destroy()};
}
	
state_index = state_idle;

flash_alpha = 0;
flash_color = c_red;