var _camX = camera_get_view_x(view_camera[0]);
var _camY = camera_get_view_y(view_camera[0]);

draw_sprite_tiled(Spr_metals, 1, _camX*0.5, _camY*0.5);
draw_sprite_tiled(Spr_metals, 0, _camX*0.3, _camY*0.3);
