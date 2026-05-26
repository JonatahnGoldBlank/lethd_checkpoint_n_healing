fade_spd = 0.02;

move_spd = 5;

attack_side = 0;
if instance_exists(Obj_mainch_2){
	attack_side = Obj_mainch_2.x - x;
} else {instance_destroy()};