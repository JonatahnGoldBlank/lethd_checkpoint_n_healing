if (place_meeting(x, y, Obj_mainch_2) && keyboard_check_pressed(ord("X"))){
	if !instance_exists(Obj_textbox) {
		create_textbox(text_id);
	}
}