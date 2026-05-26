event_inherited();

if instance_exists(Obj_mainch_2){
	x = Obj_mainch_2.bbox_left + x_diff;
	y = Obj_mainch_2.bbox_top + y_diff;
} else {instance_destroy()};

//destroy if diving
if instance_exists(Obj_dived_att_coll){
	instance_destroy();
}