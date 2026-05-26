draw_set_font(font);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_alpha(image_alpha);
draw_set_color(c_black);
//draw outline
for (var i = -1; i <= 1; i ++){
	draw_text(x+i, y+i, float_text);
}
//draw text
draw_set_color(float_col);
draw_text(x, y, float_text);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
draw_set_alpha(1);

