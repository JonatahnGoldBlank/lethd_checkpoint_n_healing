state_index();
/*
switch(state_index) {
	case 0:

		image_index = idle_image;
		image_speed = 0;
	
		if (Obj_mainch_2.x > 120) {
			//show_debug_message("wgfwvgswg");
			state_index = 1;
		}
	break;
	
	case 1:

		//show_debug_message("shshsh");
		//image_index = 0;
		image_speed = 1;
		if image_index > (image_number - 1){
			state_index = 0;
		}
	break;
}
*/
//----------destroy if got hit by parry------------//
var _trashball_inst = Obj_parry_small_trashball;

if place_meeting(x, y-80, _trashball_inst){
	instance_destroy();
	instance_destroy(_trashball_inst);
}