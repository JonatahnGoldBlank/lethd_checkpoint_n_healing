// Inherit the parent event
event_inherited();

interval_time = 5 * 60;
interval_timer = interval_time;

proj_num = 3;
proj_count = 0; //to check how many projectiles where shot
proj_gap_time = 0.1 * 60; //time between the shooting of each projectile
proj_gap_timer = proj_gap_time;

obj_proj = Obj_scoops_proj_fl1;

proj_x = 0;
proj_y = 0;

function state_rest(){
	interval_timer --;
	if (interval_timer <= 0){
		state_index = state_shoot;
		interval_timer = interval_time;
	}
	//flash before firing bullets
	if (interval_timer == 0.5*60){ //time to start the flash effect
		flash = true;
	}

	if flash{
		alpha = flash_timer/flash_time;
		if (flash_timer <= flash_time){
			flash_timer ++;
		}
		if (flash_timer >= flash_time){
			flash = false;
			flash_timer = 0;
		}
	}
}

function state_shoot(){
	if (proj_count < proj_num){
		proj_gap_timer --;
		if (proj_gap_timer <= 0){
			
			var h = sprite_get_height(sprite_index);
			var w = sprite_get_width(sprite_index);
			
			if (image_angle == 0) {
				proj_x = x + w/2;
				proj_y = y;
			}
			if (image_angle == 90){
				proj_x = x;
				proj_y = y - w/2;
			}
			if (image_angle == 180){
				proj_x = x - w/2;
				proj_y = y;
			}
			if (image_angle == 270){
				proj_x = x;
				proj_y = y + w/2;
			}
			
			var proj = instance_create_depth(proj_x, proj_y, depth, obj_proj);
			proj.image_angle = image_angle;
			proj.my_caller = object_index;
			proj.image_index = proj_count;
			proj_count ++;
			var snd_shot = Snd_small_projectile;
			audio_play_sound(snd_shot, 1, false);
			proj_gap_timer = proj_gap_time;
		}
	} else {
		state_index = state_rest;
		proj_count = 0;
	}
}

state_index = state_rest;

flash_time = 0.5 *60;
flash_timer = 0;
alpha = 0;
flash = false;

