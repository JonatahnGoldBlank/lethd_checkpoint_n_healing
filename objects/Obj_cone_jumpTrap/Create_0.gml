event_inherited();

image_speed = 0;
image_index = 0;

met = false;
wait_time = 0.1 * 60; //how much time to wait before making the cone jump
wait_timer = wait_time;

function state_idle () {
	
	image_speed = 0;
	image_index = 0;

	if place_meeting(x, y - 1, Obj_mainch_2) {
		met = true;
	}
	
	if met {
		wait_timer --;
	}
	
	if wait_timer <= 0 {
		state_index = jumpAttack;
		
	}
}

coll_appeared = false;
my_coll = noone;


function jumpAttack() {
	//handle animation
	image_speed = 1;
	if image_index >= (image_number - 1){
		state_index = state_idle;
		met = false;
		wait_timer = wait_time;
	}
	
	//collision handle (creating a different object)
	//the frames where the collision appears and dissapears
	var _image_appear = 7;
	var _image_dissappear = 20;
	var _image_highest_cone = 14;
	var _spr_index_height = sprite_get_width(sprite_index);
	
	if ((image_index == _image_appear)) && !coll_appeared {
		if !instance_exists(my_coll){
			my_coll = instance_create_depth(bbox_left + (_spr_index_height/2), bbox_bottom - 18, -1, Obj_cone_jumpTrap_coll);
		}
		coll_appeared = true;
	}
	
	if (image_index >= _image_dissappear) {
			
		coll_appeared = false;
		if instance_exists(my_coll){
				
			with my_coll {
			instance_destroy();
			my_coll = noone;
			}
		}
	}
	
	//make collision move accuratly
	var _coll_up_spd = 3.5;
	var _coll_down_spd = 4;
	if instance_exists(my_coll) {
		
		if (image_index < _image_highest_cone){
			my_coll.y -= _coll_up_spd;
		}
		
		if (image_index > _image_highest_cone){
			my_coll.y += _coll_down_spd;
		}
		
		//play sound
		if image_index == _image_highest_cone {
			audio_play_sound(Snd_coneJump_bite, 1, false, 1, 0, 1.5);
		}
	}
}

state_index = state_idle;