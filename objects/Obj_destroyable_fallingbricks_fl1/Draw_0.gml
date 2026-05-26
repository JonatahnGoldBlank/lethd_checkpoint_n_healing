if !(destroyed) {
	draw_sprite(sprite_index, 0, x, y);
}

if (destroyed){

for (var i = 0; i < sprite_get_number(bricks_spr) -1; i ++){
	draw_sprite_ext(bricks_spr, i, arr_spr_x[i]+3*i, arr_spr_y[i], 1, 1, spr_angle, c_white, spr_alpha);
}
}