
if (place_meeting(x + xspd, y, [Obj_wall, Obj_wallGrab, Obj_enemy_hand_mixer])){
	xspd = 0;
}
if (place_meeting(x, y + yspd, [Obj_wall, Obj_wallGrab, Obj_enemy_hand_mixer])){
	yspd = 0;
}
x += xspd;
y += yspd;

state_index();

if place_meeting(x, y, Obj_player_att_parent) && !immune{
	Scr_enemy_hit_sound(Snd_enemy_hit);
	flash_alpha = 1;
	myhp -= global.damage;
	state_index = state_hurt;
//	global.camera_freeze = true;
	immune = true;
	blink_time = 30;
}

if immune {
	immune_timer --;
	if (immune_timer <= 0) {
		immune_timer = immune_time;
		immune = false;
	}
}

if place_meeting(x, y, Obj_mainch_2){
	Scr_mainch_hp_deal(damage);
}

//---------flash----------//
if (flash_alpha > 0){
	flash_alpha -= 0.05;
}
if (flash_alpha < 0) {flash_alpha = 0};

if (instance_exists(Obj_mainch_2)){
	face = sign(Obj_mainch_2.x - x);
}

//-------blink---------//
if (myhp > 0) {blink_interval = 4} else {blink_interval = 8};
Scr_blink(blink_time, blink_interval);

