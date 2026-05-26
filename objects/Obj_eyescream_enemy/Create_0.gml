//eye setup
player = Obj_mainch_2;
delay_time = 60;
delay_timer = delay_time;

origin_x = x;
origin_y = y;

chase_spd = 1.5;
backoff_time= 1.5 * 60; //for how long should the eye back off after gettting colliding w the player
backoff_timer = backoff_time;
hitbound = 30;
backing_off = false;

xwave_val = 15;
ywave_val = 15;
y_d = 180;

burst = false; //indicates to show if the burst occurs
damage = 24;

//pupil setup
attack_time = 3*60; //after what number of second the enemy will attack
attack_timer = attack_time;
spr_pupil = Spr_eyesCream_pupil;
pupil_img = 0;
pupil_img_spd = 0.25;
blinking = false;
eye_closed = false;

//projectile setup
proj_num = 3;
proj_spd = 2;
angle_diff = 30;
attacked = false;
Scr_lightburst();

//--------------life--------------//
hp = 50;
immune = false;


state_spawn = function() {
	visible = false;
	var xspawn = Scr_wave(origin_x + xwave_val, origin_x -  xwave_val, 1.5, 0);
	var yspawn = Scr_wave(origin_y + ywave_val - y_d, origin_y - ywave_val - y_d, 1.5, 0);
	
	var x_bound = 150;
	var y_bound = 150;
	
	//make the enemy spwan if near player, from every direction
	if (player.x < x + x_bound) && (player.x > x - x_bound){
		if (player.y < y + y_bound) && (player.y > y - y_bound){
			//create burst
			part_particles_create(ps, xspawn, yspawn, pt_ring, 50);
			state_index = state_idle;
		}
	}
	
}


state_idle = function() {
	visible = true;
	//movement
	if instance_exists(player){
		
		if delay_timer > 0 {
			
			x = Scr_wave(origin_x + xwave_val, origin_x -  xwave_val, 1.5, 0);
			y = Scr_wave(origin_y + ywave_val - y_d, origin_y - ywave_val - y_d, 1.5, 0);
		}
		
		//delay enemy
		delay_timer --;
		if delay_timer <= 0 {
			
			//deal damage
			if place_meeting(x, y, player){
				Scr_mainch_hp_deal(damage);
			}
			
			delay_timer = 0;
			var dir = point_direction(x, y, player.x, player.y);
			
			//make the enemy follow the player, but don't get too close to it if the playeer doesn't move
			if (!place_meeting(x, y, player) && !backing_off) {
				x += lengthdir_x(chase_spd, dir) + Scr_wave(1, - 1, 1.5, 0);
				y += lengthdir_y(chase_spd, dir) + Scr_wave(1, - 1, 1.5, 0);
			}
			if (place_meeting(x, y, player)) {
				backing_off = true;
			}
			if backing_off {
				backoff_timer --;
				x += lengthdir_x(chase_spd, -dir) + Scr_wave(1, - 1, 1.5, 0);
				y += lengthdir_y(chase_spd, -dir) + Scr_wave(1, - 1, 1.5, 0);
				
				if backoff_timer <= 0 {
					backoff_timer = backoff_time;
					backing_off = false;
				}
			}
		}
	}
	
	//-----------------------pupil attack control------------------------//
	
	attack_timer --;
	if attack_timer <= 0 {
		//first, initiate the attack timer
		attack_timer = attack_time;
		//blink
		blinking = true;
	}
	
	//image index control
	if blinking {
		if pupil_img <= (sprite_get_number(spr_pupil)){
			if !eye_closed {
				pupil_img += pupil_img_spd;
					if pupil_img == (sprite_get_number(spr_pupil)){
					eye_closed = true;
					}
			}
		}
		
		if eye_closed {pupil_img -= pupil_img_spd};
		
		if eye_closed && (pupil_img == 0){
			pupil_img = 0;
			blinking = false;
			eye_closed = false;
		}
	}
	
	//create projectiles
	if pupil_img == ((sprite_get_number(spr_pupil))*pupil_img_spd) {
		if !attacked {
			for (var i = 0; i < proj_num; i ++) {
				var proj = instance_create_depth(x, y, depth-1, Obj_eyesCream_projectile);
				var base_angle = point_direction(x, y, player.x, player.y);
				var angle_offset = (i - (proj_num - 1)/2) * angle_diff;
				var dir = base_angle + angle_offset;
			
				proj.direction = dir;
				proj.image_angle = dir;
				proj.speed = proj_spd;
				attacked = true;
			}
		}
	} else {
		attacked = false;
	}
	
	//dissapear if player goes out of room
	if ((player.x > room_width) || (player.x < 0)) || ((player.y > room_height) || (player.y < 0)) {
		state_index = state_spawn;
		delay_timer = delay_time;
		//create burst
		part_particles_create(ps, x, y, pt_ring, 50);
	}
	
	//get damaged
	Scr_enemy_damaged();
	
	if hp <= 0 {
		state_index = state_dead;
	}
	
}

offset = 1;
fade_spd = 0.01;
fade_time = 2*60;
fade_timer = fade_time;
state_dead = function() {
	
	var micro_amount = 1.01;
	offset = offset*micro_amount;
	x = choose(x - offset, x + offset);
	y = choose(y - offset, y + offset);
	
	fade_timer --;
	if fade_time > 0 {
		part_particles_create(ps, x, y, pt_ring, fade_timer/11);
	}
	image_alpha -= fade_spd;
	if image_alpha <= 0 {
		instance_destroy();
	}
}

state_index = state_spawn;