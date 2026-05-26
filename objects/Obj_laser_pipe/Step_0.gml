if image_index >= (image_number - 1){
	if !achieved_end {
	achieved_end = true;
	}
	//image_speed = 0;
}

if achieved_end {
Scr_destroy_when_out_of_room();
}