//draw_text(150,0, y);

var spr_part = Spr_spikeball_chainpart;
var parts_num = 8; //how many parts are in the chain
var height_diff = 18; //spaces between parts

var chain_h = parts_num * height_diff;
var chain_y = origin_y - chain_h;

var ball_size = Scr_wave(grand_scale, petit_scale, duration*2, 0); //like the wave of the sprite's image scales
//show_debug_message(ball_size);
if ball_size <= 1 {
draw_self();
}

for (var i = 0; i < ((parts_num*height_diff)); i += height_diff){
	//var _yy= i;
	var _yy = Scr_wave(0, i, duration, 0);
	draw_sprite_ext(
		spr_part,
		0,
		x,
		origin_y - distance + (sprite_get_height(spr_index))*1.3 + _yy,
		(0.7 +(0.05*((i*Scr_wave(grand_scale, petit_scale, 2*duration, 0))/height_diff))),
		(0.7 +(0.05*((i*Scr_wave(grand_scale, petit_scale, 2*duration, 0))/height_diff))), 
		0,
		image_blend,
		image_alpha
	);
}

if ball_size > 1 {
draw_self();
}