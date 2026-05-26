var bg_index = Spr_trashcanPile_bg;

var _camx = camera_get_view_x(view_camera[0]);
var _camy = camera_get_view_y(view_camera[0]);

var _p = 0.6;

draw_sprite_tiled(
	bg_index,
	0,
	_camx * _p,
	_camy * _p
);