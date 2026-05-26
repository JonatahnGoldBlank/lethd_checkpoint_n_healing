if my_manager != noone {
//	show_debug_message(my_manager);
	for (var i = 0; i < instance_number(Obj_gridbox_puzzle_manager); i ++){
		var manager_inst = instance_find(Obj_gridbox_puzzle_manager, i);
		if manager_inst.name == my_manager {
			if manager_inst.solved {
				destroyed = true;
			}
		}
	}
}

if destroyed {
	destroy_timer --;
	if (destroy_timer <= 0){
		image_alpha -= 0.05;
	}
	if image_alpha <= 0 {
		//destroy object and create particle system
		part_particles_create(
		Obj_particle_systems.ps_ski_land_snow, 
		x + (bbox_right - bbox_right)/2, 
		y + (bbox_bottom - bbox_top)/2, 
		Obj_particle_systems.pt_ski_land_snow, 10);
		instance_destroy();
	}
}


/*
//control setup
var left_key = keyboard_check_pressed(vk_left);
var right_key = keyboard_check_pressed(vk_right);
var up_key = keyboard_check_pressed(vk_up);
var down_key = keyboard_check_pressed(vk_down);

var accept_key = keyboard_check_pressed(ord("X"));

//if (!place_meeting(x, y, [Obj_wall, Obj_wallGrab, Obj_gridbox_puzzle_unit])){
if !moving {
	if (right_key){moving_right = true};
	if (left_key){moving_left = true};
	if (down_key){moving_down = true};
	if (up_key){moving_up = true};
}
//}

if (moving_right || moving_down || moving_left || moving_up) {moving = true};
if !(moving_right && moving_down && moving_left && moving_up) {moving = false};

if (!place_meeting(x + move_spd, y, [Obj_wall, Obj_wallGrab, Obj_gridbox_puzzle_unit])){
	if (moving_right){x += move_spd};
} else {moving_right = false};

if (!place_meeting(x - move_spd, y, [Obj_wall, Obj_wallGrab, Obj_gridbox_puzzle_unit])){
	if (moving_left){x -= move_spd};
} else {moving_left = false};

if (!place_meeting(x, y + move_spd, [Obj_wall, Obj_wallGrab, Obj_gridbox_puzzle_unit])){
	if (moving_down){y += move_spd};
} else {moving_down = false};

if (!place_meeting(x, y - move_spd, [Obj_wall, Obj_wallGrab, Obj_gridbox_puzzle_unit])){
	if (moving_up){y -= move_spd};
} else {moving_up = false};


