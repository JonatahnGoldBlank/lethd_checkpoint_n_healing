hp = 250;
level = 0;

hover_h = 120;

//----------intro---------//
rise_spd = 5;
intro_wait_time = 60;
intro_wait_timer = intro_wait_time;

function state_intro(){
	if (y > hover_h){
		y -= rise_spd;
	}
	if (y <= hover_h){
		intro_wait_timer --;
	}
	if (intro_wait_timer <= 0){
		state_index = state_l0_idle;
	}
	
}
function state_l0_idle(){
	
}
function state_l0_attack(){
	
}
function state_l0_drop(){
	
}
function state_l0_crashed(){
	
}

state_index = state_intro;