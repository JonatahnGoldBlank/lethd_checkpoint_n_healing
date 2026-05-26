for (var i = 0; i < sprite_get_number(spr_bg); i ++){
	if (i != 2){
		draw_sprite_tiled(spr_bg, i, x_pos[i], y_pos[i]);
	}
}