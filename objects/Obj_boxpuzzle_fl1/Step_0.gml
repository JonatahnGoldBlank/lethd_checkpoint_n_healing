if (solved){
	Scr_blink(blink_time, blink_interval);
	fade_blink_time --;
	if (fade_blink_time <= 0){
		instance_destroy();
	}
}
