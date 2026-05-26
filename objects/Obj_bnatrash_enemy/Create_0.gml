spr_walkleft = Spr_bnatrash_en_walk_left;
spr_walkright = Spr_bnatrash_en_walk_right;
walkspd = 1;
randomize () {
face = choose(-1, 1);
}
edge_dist = 30;


function state_idle () {
	//sprite_control
	if face == 1 { //walking to the right
		sprite_index = spr_walkright;
	} else
	if face == -1 {  //walking to the left
		sprite_index = spr_walkleft;
	}
	
	x += walkspd*face;
	
	if (!place_meeting(x + ((walkspd + edge_dist)*face), y + 1, Obj_wall)) ||(place_meeting(x + ((walkspd + edge_dist)*face), y-1, Obj_wall)){ //if there's no wall at edge
		face = -face;
	}
}

state_index = state_idle;