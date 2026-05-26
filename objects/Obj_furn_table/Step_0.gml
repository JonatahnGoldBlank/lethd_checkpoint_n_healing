//behave();
var att_coll = Obj_player_att_parent;
if (!destroyed) && place_meeting(x, y, att_coll){
	for (var i = 0; i < sprite_get_number(destroyed_spr); i ++){
		arr_vspd[i] = random_range(-2, -6);
		arr_hspd[i] = random_range(0.5, 4);
		arr_spr_x[i] = x;
		arr_spr_y[i] = y;
	}
	destroyed = true;
	face = sign(x - att_coll.x);
}

if destroyed {
	spr_alpha -= 0.005;
	for (var i = 0; i < sprite_get_number(destroyed_spr) -1; i ++){
	spr_angle = lerp (spr_angle, dir, 0.5);
	arr_spr_x[i] += face*arr_hspd[i];
	arr_vspd[i] += grav;
	arr_spr_y[i] += arr_vspd[i];
	}
}

if (spr_alpha <= 0) {instance_destroy()};