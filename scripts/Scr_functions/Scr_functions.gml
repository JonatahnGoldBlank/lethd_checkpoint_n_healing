function controlsSetUp()
{
	bufferTime = 3;

	jumpKeyBuffered = 0;
	jumpKeyBufferTimer = 0;

}



function getControls()
{
	//Directional inputs	
	rightkey = gamepad_button_check(0, gp_padr) + keyboard_check(ord("D")) + keyboard_check(vk_right);
	rightkey = clamp(rightkey, 0, 1);
	
	leftkey = gamepad_button_check(0, gp_padl) + keyboard_check(ord("A")) + keyboard_check(vk_left);
	leftkey = clamp(leftkey, 0, 1);
	
	downkey = gamepad_button_check(0, gp_padd) + keyboard_check(ord("S")) + keyboard_check(vk_down);
	downkey = clamp(downkey, 0, 1);
	
	upkey = gamepad_button_check(0, gp_padu) + keyboard_check(ord("W")) + keyboard_check(vk_up);
	upkey = clamp(upkey, 0, 1);
	
	upkeyPressed = gamepad_button_check_pressed(0, gp_padu) + keyboard_check_pressed(ord("W")) + keyboard_check_pressed(vk_up);
	upkeyPressed = clamp(upkeyPressed, 0, 1);
	
	downkeyPressed = gamepad_button_check_pressed(0, gp_padd) + keyboard_check_pressed(ord("S")) + keyboard_check_pressed(vk_down);
	downkeyPressed = clamp(downkeyPressed, 0, 1);
	
	
	//action inputs
	jumpKeyPressed = keyboard_check_pressed(vk_space) + gamepad_button_check_pressed(0, gp_face1);
	jumpKeyPressed = clamp(jumpKeyPressed, 0, 1);
	
	jumpKey =  keyboard_check(vk_space) + gamepad_button_check(0, gp_face1);
	jumpKey = clamp(jumpKey, 0, 1);
	
	runKey = gamepad_button_check(0, gp_face3) + keyboard_check(ord("C"));
	runKey = clamp(runKey, 0, 1);
	
	
	//jump key buffering
	if jumpKeyPressed || (!jumpKeyPressed && place_meeting(x, y + 1, Obj_jumpy))
	{
		
		jumpKeyBufferTimer = bufferTime;	
	}
	if jumpKeyBufferTimer > 0
	{
		jumpKeyBuffered = 1;
		jumpKeyBufferTimer --;
	} else {
		jumpKeyBuffered = 0;
	}
	
	if place_meeting(x, y + 1, Obj_jumpy){
	//	jumpKeyBufferTimer = buffer
	}
	
	acceptKey = keyboard_check(ord("X")) + gamepad_button_check(0, gp_select);
	acceptKey = clamp(acceptKey, 0, 1);
	
	dashKey =  keyboard_check_pressed(ord("Z")) + gamepad_button_check_pressed(0, gp_face4);
	dashKey = clamp(dashKey, 0, 1);
	
	dashKeyPressed =  keyboard_check(ord("Z")) + gamepad_button_check(0, gp_face4);
	dashKeyPressed = clamp(dashKeyPressed, 0, 1);
	
	attackKey = keyboard_check_pressed(ord("V")) + gamepad_button_check_pressed(0, gp_shoulderr);
	attackKey = clamp(attackKey, 0, 1);
}