//event_inherited();

if other.flag == false 
{
	image_index = 0;
} else if other.flag == true {image_index = 1};

//
//for (var i = 0; i < cell_number; i ++)
//{		
if instance_exists(Obj_guess_wordle_control) {
		 if place_meeting(x, y, Obj_mainch) && keyboard_check_pressed(ord("X")) && other.flag == false
	{
		with(Obj_guess_wordle_control) {
		if submitted == false {
			if add_to_i //basicaly keeps i in range of the cells' number
			{
				 other.switched[i] = true;
				 cell_index = cell[i];
				 cell_index.image_blend = other.image_blend;
				 other.flag = true;
				 i++;
				}
			}
		}
	 }	 
}
//} 

if instance_exists(Obj_color_wordle) {
inst_button_red.image_blend = Obj_color_wordle.r_; //red
inst_button_orange.image_blend = Obj_color_wordle.o_; //orange
inst_button_pink.image_blend = Obj_color_wordle.pi_; //pink
inst_button_purple.image_blend = Obj_color_wordle.pu_; //purple
inst_button_green.image_blend = Obj_color_wordle.g_; //green
inst_button_aqua.image_blend = Obj_color_wordle.a_; //auqa
}


