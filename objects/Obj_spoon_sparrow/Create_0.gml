//for waiting
wait_sec_num = 4;
wait_time = 60*wait_sec_num;
wait_timer = wait_time;
can_hurt = false;

//for popping
pop_sec_time = 1.4;
pop_time = pop_sec_time*60;
pop_timer = pop_time;

image_speed = 0;
image_index = 0;

state_wait = function(){
	can_hurt = false;
	image_speed = 0;
	image_index = 0;
	
	wait_timer --;
	if (wait_timer) <= 0 {
		state_index = state_pop_up;
		wait_timer = wait_time;
	}
}

state_pop_up = function(){
	can_hurt = true;
	if (pop_timer < pop_time) {
		if (image_index < image_number - 1){
			image_speed = 1;
		} else {image_speed = 0};
	} 
	
	pop_timer --;
	if (pop_timer <= 0){
		image_speed = -1;
	
		if (image_index == 0){
			state_index = state_wait;
			pop_timer = pop_time;
		}
	}
}

state_index = state_wait;