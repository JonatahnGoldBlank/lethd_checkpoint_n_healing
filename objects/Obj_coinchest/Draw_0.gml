draw_self();

if (hp <= 0){
	draw_set_alpha(coins_text_alpha);
	draw_set_font(Font_main);
	if (round((coins_text_y + ystart) mod 8) == 0){
		draw_set_color(c_red);
	}
	if (round((coins_text_y + ystart + 4) mod (8)) == 0) {
		draw_set_color(c_white);
	}
	draw_text(x + 30, coins_text_y, "+" + string(coin_num));
	draw_set_color(c_white);
	draw_set_font(Font_main);
	draw_set_alpha(1);
}