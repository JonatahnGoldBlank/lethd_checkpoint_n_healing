player_from_right = false;
close_dist = 120;
myheight = sprite_get_height(sprite_index)*image_yscale;

function state_open() {
	
	y = ystart;
	if instance_exists(Obj_mainch_2){
		var player = Obj_mainch_2;
		var player_x = player.x;
		var player_y = player.y;
		/*
		if (player_y > y){
			if (player_from_right){
				if (player_x < (x - close_dist)){
					state_index = state_closed;
				}
			}
			if !(player_from_right){
				if (player_x > (x + close_dist)){
					state_index = state_closed;
				}
			}
		}
		*/
	}
}

function state_closing(){
}

function state_closed(){
	y = ystart + myheight;
}

state_index = state_open;