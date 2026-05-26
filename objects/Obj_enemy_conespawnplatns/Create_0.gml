rad = 270;
plant_spawn_time = 4 * 60;
plant_spawn_timer = plant_spawn_time;
plant_id = noone;

immune = false;

myhp = irandom_range(20, 30);

function state_rest(){
	if instance_exists(Obj_mainch_2){
		var player = Obj_mainch_2;
		var p_x = player.x;
		var p_y = player.y;
		
		if (point_in_circle(p_x, p_y, x, y, rad)){
			state_index = state_attack;
		}
	}
}

function state_attack(){
	
	if (plant_spawn_timer <= 0) {
		plant_spawn_timer = plant_spawn_time;
	}
	
	//create plant
	if (plant_spawn_timer == plant_spawn_time){
		if (!instance_exists(plant_id)){
			plant_id = instance_create_depth(x, y+40, depth, Obj_conespawn_plant);
		}
	}
	
	plant_spawn_timer --;
	
	//return to rest if player isnt near
	if instance_exists(Obj_mainch_2){
		var player = Obj_mainch_2;
		var p_x = player.x;
		var p_y = player.y;
		
		if !(point_in_circle(p_x, p_y, x, y, rad)){
			state_index = state_rest;
		}
	}
}

function state_defeat(){
	instance_destroy();
}


state_index = state_rest;