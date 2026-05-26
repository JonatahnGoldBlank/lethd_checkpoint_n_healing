if !destroyed {
	draw_self();
}

if (destroyed){
	for (var i = 0; i < sprite_get_number(destroyed_spr)-1; i ++){
		draw_sprite_ext(destroyed_spr, i, arr_spr_x[i], arr_spr_y[i], 1, 1, spr_angle, c_white, spr_alpha);
	}
}