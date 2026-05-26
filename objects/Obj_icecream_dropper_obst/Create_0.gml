width = 600;
drop_w = 30;

function drop (repetitive_num, start_pos){
	for (var i = 0; i < (width/drop_w); i ++){
		draw_sprite_ext(Spr_coin_icon, 0, 0 + i*drop_w, 0, 1, 1, 0, c_white, 1);
		if ((i) mod (repetitive_num)) == 0 {
			draw_sprite_ext(Spr_coin_icon, 0, start_pos*drop_w + i*drop_w, 0, 1, 1, 0, c_red, 1);
		}
	}
}