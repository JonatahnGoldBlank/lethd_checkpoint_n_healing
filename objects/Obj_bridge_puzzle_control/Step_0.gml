
//call to draw the buttons
if place_meeting(x, y, Obj_mainch) && keyboard_check_pressed(ord("X"))
{
	 buttons_appeared = !buttons_appeared;
}

if buttons_appeared == true {
	global.interactive = false;
	global.doing_puzzle = true;
} else {global.interactive = true;
		global.doing_puzzle = false;}