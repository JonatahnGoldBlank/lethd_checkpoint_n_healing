damage = irandom_range(25, 30);
spin_dir = choose(-1, 1);

function state_pursue(){
	image_angle += spin_dir;
	if instance_exists(Obj_mainch_2){
		var player = Obj_mainch_2;
		var p_x = player.x;
		var p_y = player.y;
	
		var move_spd = 1.5;
	
		move_towards_point(p_x, p_y, move_spd);
	}
	
	if place_meeting(x, y, [Obj_wall, Obj_mainch_2]){
		if place_meeting(x, y, Obj_mainch_2){
			Scr_mainch_hp_deal(damage);
		}
		state_index = state_explode;
	}
}

function state_explode(){
	instance_create_depth(x, y, depth, Obj_explosion_coll_enemy);
	instance_destroy();
}

state_index = state_pursue;