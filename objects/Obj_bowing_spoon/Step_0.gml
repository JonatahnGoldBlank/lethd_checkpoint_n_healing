var r = 150;

if instance_exists(Obj_mainch_2){
	if (Obj_mainch_2.x > x - r) && (Obj_mainch_2.x < x + r){
		bows = true;
	}
}
if bows {
	image_speed = 1;
}
var bow_img = 4;
if (image_speed > 0 && image_index == bow_img){
	image_speed = 0;
}