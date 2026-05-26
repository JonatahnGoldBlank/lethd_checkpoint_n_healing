spr_idle = Spr_creepingenemyidle;
spr_spawn = Spr_creepingenemyspwan;
spr_hurt = Spr_creepingenemyhurt;
spr_diveback = Spr_creepingenemydive;
spr_perish = Spr_creepingenemyperish;

chase_spd = 4;
xspd = 0;

side = choose(1, -1);

hp = 42;
mydamage = [27, 25, 26];
current_d = mydamage[0];
immune = false;

boundxleft = 0;
boundxright = 0;
my_base = bbox_bottom;

dist_from_edge =  20;

state_spawn = function() {
	sprite_index = spr_spawn;
	if image_index > (image_number - 1){
		state_index = state_chasing;
	}
	
	if place_meeting(x, y, Obj_player_att_parent) && !immune{
		state_index = state_hurt;
	}
}

state_chasing = function() {
	
	
	sprite_index = spr_idle;
	//get hit
	if place_meeting(x, y, Obj_player_att_parent)&& !immune{
		hp -= global.damage;
		state_index = state_hurt;
	}
	
	//chase
	if instance_exists(Obj_mainch_2) {
		side = sign(Obj_mainch_2.x - x);
	}
	xspd = side * chase_spd;
	if x != Obj_mainch_2.x {
	x += xspd;
	}
	
	if place_meeting(x, y, Obj_mainch_2) || (x + xspd == Obj_mainch_2.x) || ((x < (Obj_mainch_2.x + 2)) && (x > (Obj_mainch_2.x - 2))){
		randomize() {
		current_d = array_shuffle(mydamage);
		}
		state_index = state_diveback;
	}
	
	if place_meeting(x, y, Obj_mainch_2){
		Scr_mainch_hp_deal(current_d[0]);
	}
	
	//dive if you reached the bounds
	if (x > (boundxright - dist_from_edge+1)) || (x < (boundxleft + dist_from_edge-1)) {
		//state_index = state_diveback;
	}
}

state_hurt = function() {
	immune = true;
	sprite_index = spr_hurt;
	if image_index > (image_number - 1) {
		immune = false;
		state_index = state_diveback;
	}
	
}

state_diveback = function() {
	sprite_index = spr_diveback;
	if image_index > (image_number - 1){
		state_index = state_underground;
	}
}

state_perish = function() {
	sprite_index = spr_perish;
	if image_index > (image_number - 1){
		instance_destroy();
	}
}

state_underground = function() {
	visible = false;
	immune = true;
	
	//find player
	if instance_exists(Obj_mainch_2){
		
		//check if player's inside x bounds
		var _px = Obj_mainch_2.x;
		var _py = Obj_mainch_2.bbox_bottom;
		if (_px > boundxright) && (_px < boundxleft){
			//check if player's in my height level
			if (_py == my_base){
				
				//check for what side i should run
				side = sign(Obj_mainch_2.x - x);
				//based on where the player is, find where to spawn
				
				
				if side > 0 { //player on the right
					x = boundxright - dist_from_edge;
					visible = true;
					immune = false;
					state_index = state_spawn;
				}
				
				if side < 0 { //player on the right
					x = boundxleft + dist_from_edge;
					visible = true;
					immune = false;
					state_index = state_spawn;
				}
				
			}
		}
	}
	
}

state_index = state_underground;