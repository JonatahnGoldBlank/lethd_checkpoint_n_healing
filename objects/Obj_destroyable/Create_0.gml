spr_complete = Spr_dstryble_placehold;
spr_broken = Spr_dstryble_placehold;

hp = 40;
immune = false;

sprite_index = spr_complete;
image_speed = 0;
behave = function() {
	Scr_enemy_damaged();
	if hp <= 0 {
		spr_index = spr_broken;
		image_index = 1;
	}
	
}