if global.puzzle_bridge1 == false //if the puzzle is complete, deactivate the code
{
if place_meeting(x, y, Obj_mainch) && keyboard_check_pressed(ord("X"))
{
	if bridge1_button_01011 {
	inst_pipe2.move = !inst_pipe2.move;
	inst_pipe4.move = !inst_pipe4.move;
	inst_pipe5.move = !inst_pipe5.move;
	}
	
	if bridge1_button_10010 {
	inst_pipe1.move = !inst_pipe1.move;
	inst_pipe4.move = !inst_pipe4.move;
		
	}
	
	if bridge1_button_00110 {
	inst_pipe3.move = !inst_pipe3.move;
	inst_pipe4.move = !inst_pipe4.move;
	}
}

}