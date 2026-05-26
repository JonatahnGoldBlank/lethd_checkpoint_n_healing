var _up_key = keyboard_check_pressed(vk_up);
var _down_key = keyboard_check_pressed(vk_down);
var _right_key = keyboard_check_pressed(vk_right);
var _left_key = keyboard_check_pressed(vk_left);


if place_meeting(x, y, Obj_mainch) && keyboard_check_pressed(ord("X"))
{
	 buttons_appeared = !buttons_appeared;
}

if buttons_appeared == true {
	global.interactive = false;
	global.doing_puzzle = true;
} else {global.interactive = true;
		global.doing_puzzle = false;}
		
if buttons_appeared == true {
	//select = 0;
	
	if _down_key {select ++};
	if _up_key {select --};
	
	if select > max_select_units {select = 0};
	if select < 0 {select = max_select_units};
	
	
	if _right_key {unit_target.image_index ++};
	if _left_key {unit_target.image_index --};
}

	if instance_exists(demon_room16_0) {
		
		if instance_exists(d_unit_room16_0)
		&&  instance_exists(d_unit_room16_1)
		&&  instance_exists(d_unit_room16_2) {
			
			if select == 0 {unit_target = d_unit_room16_0}
			else if select == 1 {unit_target = d_unit_room16_1}
			else if select == 2 {unit_target = d_unit_room16_2};
		}
	}
	
//flash the units
if unit_flashalpha > 0.4 {
	unit_flashalpha -= 0.005;
}
if unit_flashalpha <= 0.4 {
	unit_flashalpha = 0.6;
}

//show_debug_message(unit_flashalpha);