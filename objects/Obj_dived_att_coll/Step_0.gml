event_inherited();

timer --;
if (timer <= 0){
	instance_destroy();
}
/*
if instance_exists(Obj_mainch_2){
	x = Obj_mainch_2.bbox_left + x_diff;
	y = Obj_mainch_2.bbox_top + y_diff;
} else {instance_destroy()};