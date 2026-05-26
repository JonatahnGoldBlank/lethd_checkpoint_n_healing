accept_key = keyboard_check_pressed(ord("X"));

//buffer time to make text not get complete on the first page
if (buffer_timer >= 0){
	buffer_timer --;
}