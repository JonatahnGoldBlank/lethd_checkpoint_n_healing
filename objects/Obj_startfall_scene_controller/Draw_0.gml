//background



//cover screen with white color
depth = -999999;

var rm_w = 740;
var rm_h = 580;

draw_set_alpha(white_cover_alpha);
draw_rectangle(
	-10,
	-10,
	rm_w,
	rm_h,
	false
);
//reset alpha value
draw_set_alpha(1);