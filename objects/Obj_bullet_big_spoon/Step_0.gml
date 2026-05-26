timer1 --; 
/*
if image_index > 2 {
	image_speed = 0;
	image_index = 0;
}
*/
if timer1 <= 0 {
	timer1 = 3*60;
	image_speed = 1;	
}


