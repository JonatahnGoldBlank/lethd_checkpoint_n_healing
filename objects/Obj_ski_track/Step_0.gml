if place_meeting(x, y, Obj_mainch_2){
	if (ground_y) < bbox_bottom {
		ground_y += Obj_mainch_2.ski_slide_spd;
	}
} else {ground_y = bbox_top};

if (ground_y) > bbox_bottom {
	ground_y = bbox_bottom;
}