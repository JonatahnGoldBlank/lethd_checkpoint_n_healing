event_inherited();

if instance_exists(Obj_mainch_2){
	x_diff = x - Obj_mainch_2.bbox_left;
	y_diff = y - Obj_mainch_2.bbox_top;
}

//destroy if diving
if instance_exists(Obj_dived_att_coll){
	instance_destroy();
}