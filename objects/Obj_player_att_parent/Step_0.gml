
/*var my_enemy =  Obj_bounceback;

if place_meeting(x, y, my_enemy) {
	with my_enemy {
	//	scr_
	}
}
*/
//var my_enemy = Obj_enemy_parent;
if place_meeting(x, y, Obj_enemy_parent) {
	var my_enemy = instance_place(x, y, Obj_enemy_parent);
	Scr_screen_shake(2, 1, 1);
	if (!met_enemy){
		flash_alpha = 1;
		met_enemy = true;
	}
}
if met_enemy {
	if (flash_alpha >= 0)
	flash_alpha -= 0.03;
	if (flash_alpha <= 0) {flash_alpha = 0};
}


/*
if !shook && place_meeting(x, y, Obj_icy_cup_scoop){
	Scr_screen_shake(8, 1, 1);
	shook = true;
}