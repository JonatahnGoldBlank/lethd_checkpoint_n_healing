draw_self();

p_barw = (trash_survive_timer/(trash_survive_time))*(b_barw);

var _camx = camera_get_view_x(view_camera[0]);
var _camy = camera_get_view_y(view_camera[0]);

if place_meeting(x, y, Obj_mainch_2) {
	//draw origin bar
	draw_roundrect_ext(
		_camx + b_barx,
		_camy + b_bary,
		_camx + b_barx + b_barw,
		_camy + b_bary + b_barh,
		3,
		3,
		false
	);
	
	//draw green progress bar
	draw_set_color(c_green);
	
	draw_rectangle (
		_camx + b_barx,
		_camy + b_bary,
		_camx + b_barx + p_barw,
		_camy + b_bary + b_barh,
		false
	);
	
	//reset color
	draw_set_color(c_white);
	
	//draw ui
	var spr_counter = Spr_stench_counter;
	draw_sprite(
		spr_counter,
		image_index,
		_camx + 5,
		_camy + 5
	);
}

