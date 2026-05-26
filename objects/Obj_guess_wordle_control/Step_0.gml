/*
for (var i = 0; i < cell_number; i ++)
{		
		 if place_meeting(x, y, Obj_mainch) && keyboard_check_pressed(ord("X")) && self.flag == false
	{
		
		 other.switched[i] = true;
		 cell_index = cell[i];
		 cell_index.image_blend = other.image_blend;
		 self.flag = true;
	 }	 
} 
*/


	if i = (cell_number)
	{
		add_to_i = false;
	}


if instance_exists(Obj_color_wordle) {
inst_button_red.image_blend = Obj_color_wordle.r_; //red
inst_button_orange.image_blend = Obj_color_wordle.o_; //orange
inst_button_pink.image_blend = Obj_color_wordle.pi_; //pink
inst_button_purple.image_blend = Obj_color_wordle.pu_; //purple
inst_button_green.image_blend = Obj_color_wordle.g_; //green
inst_button_aqua.image_blend = Obj_color_wordle.a_; //auqa
}

//reset
if keyboard_check_pressed(ord("X")) && i == cell_number //meaning that we inished writing the password
{
	submitted = true;
}