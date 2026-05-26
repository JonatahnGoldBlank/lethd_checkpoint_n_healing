if !instance_exists(Obj_warp){

	
	draw_set_font(global.font_main);

	draw_set_halign(fa_center);

	var _line_col = c_blue;

	//draw menu options
	for (var i = 0; i < op_length; i ++){
		//draw outline
		draw_set_color(c_black);
		for (var ox = -1; ox <= 1; ox ++){
			for (var oy = -1; oy <= 1; oy ++){
				draw_text(room_width/2 + ox, 360+40*i + oy, option[menu_level, i]);
			}
		}
	
		draw_set_color(c_gray);
		if (pos == i){
			draw_set_color(c_white);
		}
		draw_text(room_width/2, 360+40*i, option[menu_level, i]);
		draw_set_color(c_white);
	}

	draw_set_halign(fa_left);
}

//draw the title if in the main menu room
if room == Rm_titlemenu {
	draw_sprite(Spr_game_title, 0, 0, 0);
}

