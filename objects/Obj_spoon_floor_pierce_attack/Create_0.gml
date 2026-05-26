//event_inherited();
//datat will be passed from another object (spoon leader) to create unique attacks
y_floor = 0;
r_x = 0;
l_x = 0;
//

warn_opacity = 1;

can_hurt = false;
unit_w = 60; //width of one spoon in the attack
draw_warn = function(){
	var h = 5;
	draw_set_alpha(warn_opacity);
	draw_set_color(c_red);
	draw_rectangle(x - unit_w/2, y, x + unit_w/2, y + h, false);
	draw_set_color(c_white);
	draw_set_alpha(1);
}

warn_time = 1.5*60;
warn_timer = warn_time;
warning = false;

floor_warn = function(){
	image_speed = 0;
	image_index = 0;
	can_hurt = false;
	
	if (warn_timer >= 0){
		warning = true;
		warn_timer --;
	}
	if (warn_timer == 0){
		//show_debug_message("vdbsfb");
		warning = false;
		state_index = floor_attack;
		warn_timer = warn_time;
		image_speed = 1;
	}
}

floor_attack = function(){
	can_hurt = true;
	if (image_index == image_number - 1){
		image_speed = -1;
	}
	if (image_speed < 0) && (image_index == 0){
		instance_destroy();
	}
}

state_index = floor_warn;