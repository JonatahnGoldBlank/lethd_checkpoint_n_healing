//draw_set_color(c_white);
//draw_rectangle(0,0,100,100, false);
//draw the color changing background
draw_set_alpha(fade_in_alpha);
draw_set_color(col);

draw_rectangle(0, 0, room_width, room_height, false);
draw_set_color(c_white);
draw_set_alpha(1);

//draw cones in the back
draw_sprite_tiled_ext(Spr_gameover_bg_back, image_index, bg_1_x, bg_1_x, 1, 1, comp_col, 0.7);

//draw cones in the front
draw_sprite_tiled_ext(Spr_gameover_bg_front, image_index, bg_2_x, bg_2_x, 1, 1, comp_col, 1);

//-------------draw a black rectangle on top of everything to fade away----------//
draw_set_alpha(1-fade_in_alpha);
draw_set_color(c_black);
draw_rectangle(0, 0, room_width, room_height, false);
draw_set_color(c_white);
draw_set_alpha(1);

//--------------draw title 'game over'--------------//
draw_sprite_ext(Spr_gameover_title, 0, 360, 270, 1, 1, 0, c_white, 1 - fade_in_alpha);

//draw menu options
draw_set_font(global.font_main);
for (var i = 0; i < array_length(option); i ++){
	draw_set_halign(fa_center);
	var menu_y = 360;
	var line_sep = 40;
	//draw_outline
	for (var o = -1; o <= 1; o ++){
		draw_set_color(c_black);
		if (op_index == i){
			draw_text_transformed(360 + o, menu_y + line_sep*i + o, option[i], 1.2, 1.2, 0);
		} else {
			draw_text(360 + o, menu_y + line_sep*i + o, option[i]);
		}
		draw_set_color(c_white);
	}
	//draw the options
	draw_set_color(c_grey);
	if (op_index == i){
		draw_set_color(c_white);
		draw_text_transformed(360, menu_y + line_sep*i, option[i], 1.2, 1.2, 0);
	} else {
		draw_text(360, menu_y + line_sep*i, option[i]);
	}
	draw_set_color(c_white);
	draw_set_halign(fa_left);
}