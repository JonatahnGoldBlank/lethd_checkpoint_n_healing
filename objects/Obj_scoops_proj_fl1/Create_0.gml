image_speed = 0;
spd = 14;

my_origin_wall = noone;
dir = 0;
my_caller = noone;


if (place_meeting(x, y, Obj_shooter_fl1_obst)){
//	show_debug_message("!!");
	my_origin_wall = Obj_shooter_fl1_obst.object_index;
	
}else my_origin_wall = noone;


if (my_caller != noone){
	dir = my_caller.image_angle;
	image_angle = dir;
}
image_angle = dir;

met_puzzle_button = false;
made_explosion = false;
