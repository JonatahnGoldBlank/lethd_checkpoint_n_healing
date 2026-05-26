// Inherit the parent event
event_inherited();

//animation for when speaking 
if (instance_exists(Obj_textbox)) && place_meeting(x, y, Obj_mainch_2){
	if (Obj_textbox.draw_char < Obj_textbox.text_length[Obj_textbox.page]){
		image_speed = 1;
	} else {
		image_speed = 0;
		image_index = 0;
		
		}
} 

