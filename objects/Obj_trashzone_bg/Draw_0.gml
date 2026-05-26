var _camx = camera_get_view_x(view_camera[0]);
var _camy = camera_get_view_y(view_camera[0]);

var _spr_index = Spr_trashzone_bg1;
var _p = 0.8;
draw_sprite_tiled(_spr_index, 0, _camx*_p, _camy*_p);