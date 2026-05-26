draw_self();

//draw the buttons
if buttons_appeared 
{
	draw_sprite(Spr_puzzle1_buttons_red, 1, buttons_row_x, buttons_row_y);
	draw_sprite(Spr_puzzle1_buttons_purple, 1, buttons_row_x + buttons_x + buttons_spaces, buttons_row_y);
	draw_sprite(Spr_puzzle1_buttons_green, 1, buttons_row_x + 2*(buttons_x + buttons_spaces), buttons_row_y);
	draw_sprite(Spr_puzzle1_buttons_pink, 1, buttons_row_x + 3*(buttons_x + buttons_spaces), buttons_row_y);
}

//draw_text(120, 120, global.puzzle_complete);