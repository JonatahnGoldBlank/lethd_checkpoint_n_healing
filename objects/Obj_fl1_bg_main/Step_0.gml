for (var i = 0; i < sprite_get_number(spr_bg); i ++){
	spd[i] = 0.2*i;
	x_pos[i] += spd[i];
	y_pos[i] += spd[i];
//	if (x_pos[i] >= room_width) {x_pos[i] = 0};
//	if (y_pos[i] >= room_height) {y_pos[i] = 0};
}