sprite_index = Spr_hiccu_py;

move_spd = 1;
doing_nothing_timer = 4 * 60;	
get_ready_attack = 0.7;
scoop_num = 3;
attacked = false;
grav = 4;

my_damage = 14;
	
state_idle = function(){	
	if place_meeting(x, y + 1, Obj_wall) {
		grav = 0;
	} else grav = 4;
	
	x += move_spd;
	if move_spd != 0 {
		if !place_meeting(x + (move_spd), y + 1, Obj_wall) {
			move_spd = -move_spd;
		}
	}
	
	doing_nothing_timer --;
	
	if doing_nothing_timer <=  0 {
		state_index = state_single_attack;
		doing_nothing_timer = 4*60;
	}
}

state_single_attack = function(){
	
	get_ready_attack --;
	image_speed = 0;
	if get_ready_attack <= 0 && !attacked {
		for (var i = 0; i < scoop_num; i ++){
			instance_create_depth(x, y, 0, Obj_icy_cup_scoop);
			
		}
		if attacked = false{
			get_ready_attack = 0.7 * 60;
		}
		attacked = true;
	}
	
	if attacked && get_ready_attack <= 0 {
		state_index = state_idle;
		attacked = false;
		get_ready_attack = 0.7 * 60;
	}
}

state_index = state_idle;