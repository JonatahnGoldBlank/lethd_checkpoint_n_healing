state_index();

if !immune && place_meeting(x, y, Obj_player_att_parent){
	hp -= global.damage;
	immune = true;
	blink_time = 30;
	image_xscale = random_range(face*0.8, face*1.2);
	image_yscale = random_range(0.8, 1.2);
	Scr_enemy_hit_sound(Snd_enemy_hit);
}
image_xscale = lerp(image_xscale, face*1, 0.1);
image_yscale = lerp(image_yscale, 1, 0.1);

if !(place_meeting(x, y, Obj_player_att_parent)){
	immune = false;
}

if hp <= 0 {
	state_index = fall_off;
}
Scr_destroy_when_out_of_room();

if place_meeting(x, y, Obj_mainch_2){
	if (state_index != fall_off){
		Scr_mainch_hp_deal(damage);
	}
}

//-------blink---------//
if (hp > 0) {
	blink_interval = 4;
	Scr_blink(blink_time, blink_interval);
}


