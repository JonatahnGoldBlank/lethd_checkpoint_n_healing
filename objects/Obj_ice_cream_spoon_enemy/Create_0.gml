mask_index = Spr_coll25by55;

//destroy spoon if acter on their leader with mercy
if (global.plot.spoon_leader == BOSS_SPARED) {
	instance_destroy();
}

can_hurt = true;
move_spd = 1;

grav = 4;
face = choose(1, -1);
player_side = 1;
if instance_exists(Obj_mainch_2){
player_side = sign(Obj_mainch_2.x - x); //on what side the player is
}

player_near = false;
player_bounds_x = 180; //what distance the player should be before the enemy starts attacking

attacking = false;

hp = 35;
immune = false;
hit = false;
shock_time = 0.2 * 60;
shock_timer = shock_time;
dead = false;

jumpspd = 5;
jump_timer = 0.1 * 60;

//blast data
create_blast = false;
blast_image = 4; //on what image should the blast be created

blink_time = 0;
blink_interval = 4;
state_idle = function() {
	//image_blend = c_red;
	//state_spoon_enemy_index = state_dead;
	//player_side = sign(Obj_mainch_2.x - x);
/*
	grav = 4;
	

	face = sign(move_spd);

	if (place_meeting(x, y + grav, Obj_wall) || place_meeting(x, y + grav, Obj_semiSolidPlat)){ //if the enemy is standing on top the wall
		grav = 0;
		
	
		//if !attacking && !dead{
			sprite_index = Spr_ice_cream_spoon;
		x += move_spd;
			if move_spd != 0 {
			
				if place_meeting(x + (move_spd), y, [Obj_wall, Obj_semiSolidPlat]) {
					move_spd = -move_spd;
				}
				
				if !place_meeting(x + (move_spd), y + 4,  [Obj_wall, Obj_semiSolidPlat]) {
					move_spd = -move_spd;
				}
			}
	} else y += grav;
	
	//make the enemy go all the way down if falling
	if (place_meeting(x, y + grav, [Obj_wall, Obj_semiSolidPlat])){
		//grav = 0;
		while !(place_meeting(x, y+1, [Obj_wall, Obj_semiSolidPlat])){
			y ++;
		}
	}
*/
	can_hurt = true;
	Scr_patron(move_spd, grav, face);
//	image_xscale = sign(move_spd);
	sprite_index = Spr_ice_cream_spoon;
	
	//swap to rush
		if instance_exists(Obj_mainch_2){
		if point_in_rectangle(
		Obj_mainch_2.x,
		Obj_mainch_2.y, 
		x - player_bounds_x,
		bbox_top,
		x + player_bounds_x,
		bbox_bottom + 1
		){
			//{	
			//instance_destroy();
			//show_debug_message("dvdv");
			if face != 0 {
				if (sign(face) == sign(Obj_mainch_2.x - x)){
					state_spoon_enemy_index = state_rush;
					//show_debug_message("eeg");
					//player_near = true;
				}
			}
		
		} // else {player_near = false}; 
	} //else {player_near = false};

//	if player_near {
//		state_spoon_enemy_index = state_rush;
//	}// else {
	//	state_spoon_enemy_index = state_idle;
	//}


		if place_meeting(x, y, Obj_player_att_parent) && !immune {
		state_spoon_enemy_index=  state_hit;
	} //else {state_spoon_enemy_index = state_idle};
}

state_rush = function() {
	can_hurt = true;
	if (floor(image_index) >= image_number - 1) {
		state_spoon_enemy_index = state_idle;
	}
	//show_debug_message("here now");
	sprite_index = Spr_ice_cream_spoon_attack;
	//show_debug_message(image_index);
	//create blast
	var frame = floor(image_index);
//	blast_create_timer --;
	if (frame == blast_image) && !create_blast {
		
		var blast = instance_create_depth(x + 30*sign(face), y-45, depth - 1, Obj_sml_airblast);
		blast.attack_side = sign(face);
		create_blast = true;
		//blast_create_timer = blast_create_time;
	}
	if (frame != blast_image){
		create_blast = false;	
	}
	
	
	/*
	//animation handling
	if (instance_exists(Obj_mainch_2)){
	if player_side != 0 {
	//	face = sign(Obj_mainch_2.x - x);
	//	image_xscale = sign(face);
	}
	
		if (sign(face) == sign(Obj_mainch_2.x - x)){
		if !point_in_rectangle(
			Obj_mainch_2.x,
			Obj_mainch_2.y, 
			x - player_bounds_x,
			bbox_top,
			x + player_bounds_x,
			bbox_bottom + 1
			) {
				state_spoon_enemy_index = state_idle;
			}
		}
		
		if (sign(face) != sign(Obj_mainch_2.x - x)){
			state_spoon_enemy_index = state_idle;
		}
	}
	*/
	if place_meeting(x, y, Obj_player_att_parent) && !immune {
		state_spoon_enemy_index = state_hit;
	} 
}

state_hit = function() {
	can_hurt = true;
	if hp <= 0 {
		state_spoon_enemy_index = state_dead;
	} 
	//image_blend = c_white;
//	jump_timer --;
//	if jump_timer > 0 {
//		y -= jumpspd;
//	} else {jump_timer = 0};
	sprite_index = Spr_ice_cream_hit;
	shock_timer --;
	if shock_timer > (shock_time/2) {
		y -= jumpspd;
		image_speed = 0;
	} 
	if shock_timer <= (shock_time/2) {
		image_speed = 1;
		if !(place_meeting(x, y + grav, [Obj_wall, Obj_semiSolidPlat])){
			y += grav;
		}
		if (place_meeting(x, y + grav, [Obj_wall, Obj_semiSolidPlat])){
			if !(place_meeting(x, y+1, [Obj_wall, Obj_semiSolidPlat])){
				y ++;
			}
		}
	}
	if (shock_timer <= 0){
		//jump_timer = 0.1 * 60;
		//grav = 4;
		//if place_meeting(x, y, Obj_wall) {
			state_spoon_enemy_index = state_idle;
		//}
		shock_timer = shock_time;
	}
	
	
}

state_dead = function() {
	can_hurt = false;
	sprite_index = Spr_ice_cream_spoon_defeat;
//	if (image_index >= image_number - 1){
		image_speed = 0;
		image_alpha -= 0.02;
		if image_alpha <= 0 {
			instance_destroy();
		}
//	}
}

state_spoon_enemy_index = state_idle;