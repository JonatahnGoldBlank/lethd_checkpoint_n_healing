function Scr_enemy_damaged(){
	
	if place_meeting(x, y, Obj_player_att_parent) && !immune{
		hp -= global.damage;
		if !instance_exists(Obj_freeze_frame){
			instance_create_depth(x, y, depth, Obj_freeze_frame);
		}
		immune = true;
	} else if !place_meeting(x, y, Obj_player_att_parent) {immune = false};

}

function Scr_patron (mspd, grav, fc){

	//grav = 4;
	face = fc;
	image_xscale = sign(face);
	move_spd = mspd;
	var my_semisolid = Obj_semiSolidPlat;
	if (place_meeting(x, y + grav, Obj_wall) || place_meeting(x, y + grav, Obj_semiSolidPlat)){ //if the enemy is standing on top the wall
		grav = 0;
		
			if face != 0 {
			if place_meeting(x + move_spd*sign(face), bbox_bottom, [Obj_wall])
			|| (place_meeting(x + move_spd*sign(face), bbox_bottom, [Obj_wall, Obj_semiSolidPlat]) && bbox_bottom == my_semisolid.bbox_top)
			|| !place_meeting(x + sign(face)*(sprite_get_width(sprite_index)), y + 4, [Obj_wall, Obj_semiSolidPlat])
				{
					face = -face;
				}
			}
		x += move_spd*sign(face);
		
	} else y += grav;
	
	//make the enemy go all the way down if falling
	if (place_meeting(x, y + grav, [Obj_wall, Obj_semiSolidPlat])){
		//grav = 0;
		while !(place_meeting(x, y+1, [Obj_wall, Obj_semiSolidPlat])){
			y ++;
		}
	}
}

function get_random_dot_in_circle(rad, cx, cy){
	var angle = random(360);
	var dist = sqrt(random(1))*rad;
	
	var px = cx + lengthdir_x(dist, angle);
	var py = cy + lengthdir_x(dist, angle);
	
	return [px, py];
}

function Scr_enemy_hit_sound(hit_sound){
	var snd = audio_play_sound(hit_sound, 10, false);
	var pitch = random_range(0.8, 1.2);
	audio_sound_pitch(snd, pitch);
}