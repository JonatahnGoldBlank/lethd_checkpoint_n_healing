var att_coll = Obj_player_att_parent;
if (place_meeting(x, y, att_coll)) && !destroyed{
	destroyed = true;
	face = sign(x - att_coll.x);
//	vspd = -3;
	dir = irandom_range(15, 45)*-face;
	
	for (var i = 0; i < sprite_get_number(bricks_spr) -1; i ++){
		arr_vspd[i] = random_range(-2, -6);
		arr_hspd[i] = random_range(0.5, 4);
		arr_spr_x[i] = x;
		arr_spr_y[i] = y;
	}
}

if destroyed {
	spr_alpha -= 0.005;
	for (var i = 0; i < sprite_get_number(bricks_spr) -1; i ++){
	spr_angle = lerp (spr_angle, dir, 0.5);
	arr_spr_x[i] += face*arr_hspd[i];
	arr_vspd[i] += grav;
	arr_spr_y[i] += arr_vspd[i];
	}
}

//destroy if sprite alpha is 0 and so the sprite is invisible
if (spr_alpha <= 0){instance_destroy()};