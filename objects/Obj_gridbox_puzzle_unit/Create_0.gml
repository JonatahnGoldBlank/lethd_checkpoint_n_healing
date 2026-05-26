// Inherit the parent event
event_inherited();

if global.plot.fl1_gridbox_puzzle_solved && room == Room66 {
	instance_destroy();
}
if global.plot.fl1_gridbox_puzzle_janitor_key_solved && room == Rm_fl1_janitor_key{
	instance_destroy();
}

image_index = 0; //irandom_range(0, image_number -1);
image_speed = 0;
depth = -9999999;
move_spd = 2;

moving = false;
moving_right = false;
moving_left = false;
moving_down = false;
moving_up = false;

my_manager = noone;

destroyed = false;

destroy_time = 60;
destroy_timer = destroy_time;

