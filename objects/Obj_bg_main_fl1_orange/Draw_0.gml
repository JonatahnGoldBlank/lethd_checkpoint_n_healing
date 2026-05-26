var camx = camera_get_view_x(view_camera[0]);
var camy = camera_get_view_y(view_camera[0]);

var _p = 0.7;
if bg == 1 || bg == 2 {
	_p = 1;
}
draw_sprite_tiled(Spr_fl1_bg_main_2, bg, camx * _p , camy * _p);