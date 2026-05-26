if (instance_exists(Obj_mainch_2)){
	if (from_right){
		if (Obj_mainch_2.x <= bbox_right){
			image_index = 1;
		}
	}
	
	if (from_left){
		if (Obj_mainch_2.x >= bbox_left){
			image_index = 1;
		}
	}
	if (from_below){
		if (Obj_mainch_2.y <= bbox_bottom){
			image_index = 1;
		}
	}
	if (from_above){
		if (Obj_mainch_2.y >= bbox_top){
			image_index = 1;
		}
	}
}