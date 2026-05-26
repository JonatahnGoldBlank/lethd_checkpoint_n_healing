if (instance_exists(Obj_mainch_2)){
	if (place_meeting(x, y - 1, Obj_mainch_2)) && (Obj_mainch_2.bbox_bottom <= bbox_top) {
		met_player = true;
	}
}

if !(place_meeting(x, y - 1, Obj_mainch_2)){
	if met_player {
		falling = true;
		instance_destroy(myplat);
	}
}

if falling {
	y += 3;
	image_alpha -= 0.05;
}
if (image_alpha <= 0){
	instance_destroy();
}