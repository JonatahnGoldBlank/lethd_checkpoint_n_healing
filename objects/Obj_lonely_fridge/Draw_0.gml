
draw_set_alpha(1);

var sheet_x = 585;
var sheet_y = 315;

draw_sprite_ext(
	Spr_rotating_sheet,
	image_index,
	sheet_x - sprite_get_width(Spr_rotating_sheet),
	sheet_y,
	1,
	1,
	angle[1],
	c_dkgray,
	1
);

draw_sprite_ext(
	Spr_rotating_sheet,
	image_index,
	sheet_x,
	sheet_y,
	1,
	1,
	angle[0],
	c_white,
	1
);



draw_text(x, y, angle[0]);
draw_text(x, y+30, angle[1]);