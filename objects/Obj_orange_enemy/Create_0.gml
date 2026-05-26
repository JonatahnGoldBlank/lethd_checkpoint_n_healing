mask_index = Spr_coll_70by70;
grav = 4;
face = 1;
move_spd = 1;
xspd = 0;

hurt_time = 60;
hurt_timer = hurt_time;

spr_idle = Spr_orange_icecream_enemy;
spr_hurt = Spr_orange_icecream_enemy_hurt;
spr_defeat = Spr_orange_icecream_enemy_defeat;
spr_defeat_fall = Spr_orange_icecream_enemy_fall;

fall_spd = 1;
death_fall_spd = 5;

bounce_spd = 2;

bounce_time = 5
bounce_timer = bounce_time;

immune = false;
myhp = 34;
can_hurt = true;

damage_amount = 24;

if (myhp <= 0){instance_destroy()};

function state_idle (){
	sprite_index = spr_idle;
	/*
sprite_index = spr_idle;
image_xscale = sign(face);

	grav = 4;
	
	face = sign(move_spd);

	if (place_meeting(x, y + grav, Obj_wall) || place_meeting(x, y + grav, Obj_semiSolidPlat)){ //if the enemy is standing on top the wall
		grav = 0;
		
		x += move_spd;
			if move_spd != 0 {
				if //(place_meeting(x + (move_spd)*(sprite_get_width(sprite_index)), y, [Obj_wall, Obj_semiSolidPlat])) ||
				!(place_meeting(x + (move_spd)*(sprite_get_width(sprite_index)), y + 2,  [Obj_wall, Obj_semiSolidPlat]))
				{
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

Scr_patron(move_spd, grav, face);

	//--switch to hurt--//
	if place_meeting(x, y, Obj_player_att_parent){
		state_index = state_hurt;
	}
	
	//--ping-pong animation--//
	if (image_index >= image_number - 1)
	{
	    //image_index = image_number - 1;
	    image_speed = -1;
	}
	else if (image_index <= 0)
	{
	    image_index = 0;
	    image_speed = 1;
	}
	
	can_hurt = true;
}

function state_hurt () {
	sprite_index = spr_hurt;
	hurt_timer --;
	
	bounce_timer --;
	if bounce_timer > 0 {
		y -= bounce_spd;
	} 
	if bounce_timer < 0 {
		//make the enemy go all the way down if falling
	//if (place_meeting(x, y + grav, [Obj_wall, Obj_semiSolidPlat])){
		//grav = 0;
		var my_semiplat = Obj_semiSolidPlat;
		if place_meeting(x, y + bounce_spd, [Obj_wall])
		|| (place_meeting(x, y + bounce_spd, [my_semiplat]) && bbox_bottom < my_semiplat.bbox_top){
			while!(place_meeting(x, y + 1, [Obj_wall, Obj_semiSolidPlat])){
				y ++;
			}
		} else
		if !(place_meeting(x, y + bounce_spd, [Obj_wall]))
		|| (!(place_meeting(x, y + bounce_spd, [my_semiplat])) && bbox_bottom < my_semiplat.bbox_top)
		{
			y += bounce_spd;
		}
//	}
	}
	
	//recalculate face
	if instance_exists(Obj_mainch_2){
//		move_spd = move_spd*sign((Obj_mainch_2.x - x));
	}

	if hurt_timer <= 0 {
		
		if myhp <= 0 {
			state_index = state_defeat;
		} else {
			state_index = state_idle;
			hurt_timer = hurt_time;
			bounce_timer = bounce_time;
			immune = false;
		}
	}
	
	can_hurt = true;
}

function state_defeat () {
	can_hurt = false;
	image_speed = 1;
	sprite_index = spr_defeat;
	y += 1;
	if (image_index > (image_number - 1)){
		state_index = state_defeat_fall;
	}
	
}

function state_defeat_fall () {
	can_hurt = false;
	//face = 1;
	sprite_index = spr_defeat_fall;
	y += death_fall_spd;
	Scr_destroy_when_out_of_room();
}

state_index = state_idle;