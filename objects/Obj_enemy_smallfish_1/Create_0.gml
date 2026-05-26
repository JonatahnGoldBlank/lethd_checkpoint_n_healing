boundxleft = 0;
boundxright = 0;

spr_idle = Spr_enemy_smallfish1idle;
spr_launch = Spr_enemy_smallfish1launch;
spr_diveback = Spr_enemy_smallfish1diveback;

immune = false;
linger_time = 60 * 1.5;
linger_timer = linger_time;

plan_time = 1.2 * 60; //time it takes before launching attack
plan_timer = plan_time;

player_xbound = 30; //how close the player needs to be for the fish to attack

wait_time = [1 * 60, 1.7 * 60, 0.8 * 60];

randomize(){
	arr = array_shuffle(wait_time);
	wait_timer = wait_time[0];
}

my_height = 90;

swim_spd = 1.5;
xspd = 0;

randomize() {
face = choose(1, -1);
}

var currentplayerx = 0;

state_launch = function () {
	immune = false;
	sprite_index = spr_launch;
	if image_index > (image_number -1) {
		state_index = state_linger;
	}
}

state_linger = function () {
	
	sprite_index = spr_idle;
	linger_timer --;
	
	if linger_timer <= 0 {
		state_index = state_diveback;
		linger_timer = linger_time;
	}
}

state_hit = function () {
	
}

state_diveback = function () {
	immune = true;
	sprite_index = spr_diveback;
	if image_index > (image_number - 1) {
		state_index = state_underwater;
	}
}

state_underwater = function () {
	sprite_index = spr_diveback;
	image_speed = 0;
	image_index = (image_number -1);
	
	xspd = swim_spd * face;
	x += xspd;
	if ((x + xspd*face) > boundxright) || ((x + xspd*face) < boundxleft){
		face = - face;
	}
	
	if instance_exists(Obj_mainch_2) {
		//check if the player is in the general x bounds
		if (Obj_mainch_2.x > boundxleft) && (Obj_mainch_2.x < boundxright){
		
			//check if the player is in y bounds
			if (Obj_mainch_2.y >= (y - my_height) && (Obj_mainch_2.y <= y)) {
				
				wait_timer --;
				
				
				
				if wait_timer == 0 {
					wait_timer = 0;
					plan_timer --;
					//find where to launch
					currentplayerx = Obj_mainch_2.x;
					x = currentplayerx;
				}
				
				if plan_timer <= 0 {
					
					state_index = state_launch;
					arr = array_shuffle(wait_time);
					wait_timer = wait_time[0];
					plan_timer = plan_time;
					image_speed = 1;
				}
			}
		}
	}
}

state_index = state_underwater;