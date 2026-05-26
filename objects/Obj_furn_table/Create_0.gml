spr_complete = Spr_dstryble_placehold;
spr_broken = Spr_dstryble_placehold;
grav = 0.75;
hp = 4;
immune = false;
destroyed = false;
//sprite_index = spr_complete;
image_speed = 0;
behave = function() {
	Scr_enemy_damaged();
	if hp <= 0 {
		audio_play_sound(Snd_break_block, 1, false);
		destroyed = true;
	}
	
}
destroyed_spr = Spr_furn_table_destroyed;
face = 1;
arr_spr_x = [];
arr_spr_y = [];
arr_vspd = [];
arr_hspd = [];

spr_alpha = 1;
spr_angle = 0;
dir = 45;