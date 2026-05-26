if !immune && (place_meeting(x, y, Obj_player_att_parent)){
	hp -= global.damage;
	immune = true;
}
if !(instance_exists(Obj_player_att_parent)){
	immune = false;
}

if (hp <= 0){
	coins_text_y -= coins_text_spd;
	coins_text_alpha -= 0.01;
	if !opened {
		global.coins += coin_num;
		opened = true;
		if !instance_exists(Obj_freeze_frame){
		//	instance_create_depth(x, y, depth, Obj_freeze_frame);
		}
		var open_snd = Snd_treasurechest1;
		audio_play_sound(open_snd, 100, false);
	}	
}

if opened {
		var sml_amt = 0.05;
	if (image_alpha > - sml_amt){
	image_alpha -= sml_amt;
	}
}