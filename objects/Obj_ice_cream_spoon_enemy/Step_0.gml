//grav = 4;
state_spoon_enemy_index();
//Scr_enemy_backoff();
//if hp > 0 {state_spoon_enemy_index()};
//------------swap to dead-----------------//
if hp <= 0 {
	//instance_destroy();
//	if !place_meeting(x, y, Obj_wall){
//		y += grav;
//	}
//	if place_meeting(x, y  + grav, Obj_wall){
		state_spoon_enemy_index = state_dead;
//	}
} 

//	if place_meeting(x, y, Obj_player_att_parent) {
//		state_spoon_enemy_index = state_hit;
//	} 

//lerp
//image_xscale = lerp(image_xscale, 1*-face, 0.1);
//image_yscale = lerp(image_yscale, 1*-face, 0.1);
var d = 14;
if place_meeting(x, y, Obj_mainch_2){
	if (state_spoon_enemy_index != state_dead){
		Scr_mainch_hp_deal(d);
	}
}

	if place_meeting(x, y, Obj_player_att_parent) && !immune{
		//play sound
		Scr_enemy_hit_sound(Snd_enemy_hit);
		if (state_spoon_enemy_index != state_dead){
//			image_xscale = random_range(-face*0.75, -face*1.25);
//			image_yscale = random_range(0.75, 1.25);
			blink_time = 30;
		}
		hp -= global.damage;
		immune = true;
	} else if !place_meeting(x, y, Obj_player_att_parent) {immune = false};

if (hp > 0) {blink_interval = 4} else {blink_interval = 8};
Scr_blink(blink_time, blink_interval);

//show_debug_message(state_spoon_enemy_index);

//y += grav;
/*
	if place_meeting(x, y + 1, Obj_wall) { //if the enemy is standing on top the wall
		grav = 0;
	}